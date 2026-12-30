#!/usr/bin/env bash
set -euo pipefail

# SSH keys to load
KEYS=(
    "$HOME/.ssh/id_ed25519_gkonto"
    "$HOME/.ssh/id_ed25519_jkonto"
)

# Key lifetime: 24 hours
KEY_LIFETIME="24h"

## 1. Install OpenSSH if missing
#if ! command -v ssh-agent >/dev/null 2>&1; then
#    echo "Installing OpenSSH..."
#
#    if command -v pacman >/dev/null 2>&1; then
#        sudo pacman -S --needed openssh
#    else
#        echo "Error: pacman not found." >&2
#        exit 1
#    fi
#fi
#
## 2. Check required commands
#for cmd in ssh-agent ssh-add ssh-keygen; do
#    if ! command -v "$cmd" >/dev/null 2>&1; then
#        echo "Error: $cmd is missing." >&2
#        exit 1
#    fi
#done
#
## 3. Create systemd user service if missing
#SERVICE_DIR="$HOME/.config/systemd/user"
#SERVICE_FILE="$SERVICE_DIR/ssh-agent.service"
#
#if ! systemctl --user cat ssh-agent.service \
#    >/dev/null 2>&1; then
#
#    echo "Creating ssh-agent.service..."
#
#    mkdir -p "$SERVICE_DIR"
#
#    cat > "$SERVICE_FILE" <<'EOF'
#[Unit]
#Description=OpenSSH Authentication Agent
#
#[Service]
#Type=simple
#Environment=SSH_AUTH_SOCK=%t/ssh-agent.socket
#ExecStart=/usr/bin/ssh-agent -D -a %t/ssh-agent.socket
#Restart=on-failure
#
#[Install]
#WantedBy=default.target
#EOF
#
#    systemctl --user daemon-reload
#fi

# 4. Enable and start SSH agent
systemctl --user enable --now ssh-agent.service

# 5. Configure SSH socket
export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR:?}/ssh-agent.socket"

# 6. Verify agent accessibility
if ssh-add -l >/dev/null 2>&1; then
    echo "SSH agent is running."
else
    status=$?

    case "$status" in
        1)
            echo "SSH agent running; no keys loaded."
            ;;
        2)
            echo "Error: SSH agent is inaccessible." >&2
            exit 1
            ;;
        *)
            echo "Error: ssh-add failed ($status)." >&2
            exit 1
            ;;
    esac
fi

# 7. Load missing SSH keys
for key in "${KEYS[@]}"; do

    if [[ ! -f "$key" ]]; then
        echo "Warning: Key not found: $key" >&2
        continue
    fi

    # Get fingerprint from private key
    fingerprint=$(
        ssh-keygen -y -f "$key" 2>/dev/null |
        ssh-keygen -lf - 2>/dev/null |
        awk '{print $2}'
    ) || true

    if [[ -n "$fingerprint" ]] &&
       ssh-add -l 2>/dev/null |
       grep -Fq "$fingerprint"; then

        echo "Already loaded: $key"

    else
        echo "Loading: $key"
        ssh-add -t "$KEY_LIFETIME" "$key"
    fi
done

# 8. Show loaded keys
echo
echo "Loaded SSH keys:"
ssh-add -l || true
