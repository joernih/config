vim.opt.clipboard = "unnamedplus"
-- Configure SSH agent socket
local runtime_dir = vim.env.XDG_RUNTIME_DIR

if runtime_dir and runtime_dir ~= "" then
  vim.env.SSH_AUTH_SOCK = runtime_dir .. "/ssh-agent.socket"
end

vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.relativenumber = false
vim.opt.swapfile = false
vim.g.neoterm_repl_python = "python3"
vim.opt.autochdir = true
vim.g.rnvimr_viewer = ""
vim.g.rnvimr_enable_ex = 0   -- Disable extra windows to some extent
vim.g.rnvimr_draw_border = 0 -- Optional, disable floating window borders
vim.g.rnvimr_viewer = ""
-- vim.o.showtabline = 1 -- Show tabline only if more than one tab exists
-- vim.o.showtabline = 0 -- Never show tabline at all

-- compatible
-- opt.swapfile = false
-- opt.number = true
-- opt.compatible = false
-- opt.autochdir = true
--
-- local g = vim.g
-- g.gxext_opencmd = "xdg-open"
-- g.netrw_browsex_viewer = "zen-browser %s"
-- g.mapleader = ","
-- g.nvimr_localleader = ","
-- g.R_enable_nvim_term = 1
-- g.neoterm_repl_python = "python3"
-- g.neoterm_autoscroll = 1
-- g.maplocalleader = ","
--
--
