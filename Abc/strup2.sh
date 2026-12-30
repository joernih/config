#!/usr/bin/env bash
#!/usr/bin/env bash
set -euo pipefail

# SSH keys to load
KEYS=(
    "$HOME/.ssh/id_ed25519_gkonto"
    "$HOME/.ssh/id_ed25519_jkonto"
)

# Key lifetime. Empty = keep keys until logout (fewest prompts).
# Set e.g. KEY_LIFETIME="24h" to be asked again every day.
KEY_LIFETIME=""

# 4. Enable and start SSH agent
systemctl --user enable --now ssh-agent.service

# 5. Configure SSH socket
export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR:?}/ssh-agent.socket"

# Give a freshly started agent a moment to create its socket
for _ in {1..20}; do
    [[ -S "$SSH_AUTH_SOCK" ]] && break
    sleep 0.1
done

# 6. Verify agent accessibility
status=0
ssh-add -l >/dev/null 2>&1 || status=$?
case "$status" in
    0) echo "SSH agent is running." ;;
    1) echo "SSH agent running; no keys loaded." ;;
    2) echo "Error: SSH agent is inaccessible at $SSH_AUTH_SOCK." >&2; exit 1 ;;
    *) echo "Error: ssh-add failed ($status)." >&2; exit 1 ;;
esac

# 7. Find keys that are not loaded yet (uses .pub, so no passphrase prompt)
loaded=$(ssh-add -l 2>/dev/null || true)
missing=()

for key in "${KEYS[@]}"; do
    if [[ ! -f "$key" ]]; then
        echo "Warning: Key not found: $key" >&2
        continue
    fi

    fingerprint=""
    if [[ -f "$key.pub" ]]; then
        fingerprint=$(ssh-keygen -lf "$key.pub" | awk '{print $2}')
    fi

    if [[ -n "$fingerprint" ]] && grep -Fq "$fingerprint" <<<"$loaded"; then
        echo "Already loaded: $key"
    else
        missing+=("$key")
    fi
done
