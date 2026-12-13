-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
vim.api.nvim_create_autocmd("FileType", {
  pattern = "quarto",
  callback = function()
    vim.opt_local.foldenable = false
    vim.opt_local.foldlevel = 99
    vim.wo.conceallevel = 0 -- Show chunk delimiters
  end,
})
require("nvim-python-repl").setup()
-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
vim.api.nvim_create_autocmd("FileType", {
  pattern = "quarto",
  callback = function()
    vim.opt_local.foldenable = false
    vim.opt_local.foldlevel = 99
    vim.wo.conceallevel = 0 -- Show chunk delimiters
  end,
})
require("nvim-python-repl").setup()
-- /home/joernih/InitJIH/config/nvim/lua/plugins/abc.lua
-- /home/joernih/InitJIH/config/nvim/lua/config/options.lua
--
vim.keymap.set("n", "<CR>", function()
  require("nvim-python-repl").send_statement_definition()
  vim.api.nvim_command("normal! j")
end, { desc = "Send semantic unit to REPL and move down" })
-- vim.keymap.set("n", "<CR>", function()
--   require("nvim-python-repl").send_statement_definition()
-- end, { desc = "Send semantic unit to REPL" })
vim.keymap.set("n", "<leader>rs", function()
  require("nvim-python-repl").send_statement_definition()
end, { desc = "Send semantic unit to REPL" })

vim.keymap.set("v", "<leader>rv", function()
  require("nvim-python-repl").send_visual_to_repl()
end, { desc = "Send visual selection to REPL" })

vim.keymap.set("n", "<leader>rb", function()
  require("nvim-python-repl").send_buffer_to_repl()
end, { desc = "Send entire buffer to REPL" })

vim.keymap.set("n", "<leader>rx", function()
  require("nvim-python-repl").toggle_execute()
end, { desc = "Automatically execute command in REPL after sent" })

vim.keymap.set("n", "<leader>rl", function()
  require("nvim-python-repl").toggle_vertical()
end, { desc = "Create REPL in vertical or horizontal split" })

vim.keymap.set("n", "<leader>ro", function()
  require("nvim-python-repl").open_repl()
end, { desc = "Opens the REPL in a window split" })

vim.keymap.set({ "n", "v", "i", "t" }, "<leader>rr", function()
  require("nvim-python-repl").toggle_repl_win()
end, { desc = "Opens the REPL in a window split" })
