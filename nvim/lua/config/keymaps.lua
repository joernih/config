vim.keymap.set("n", "<leader>tf", function()
  local root = vim.fs.root(0, ".git") or vim.fn.getcwd()
  local tmp = vim.fn.tempname()

  vim.cmd.tabnew()
  local buf = vim.api.nvim_get_current_buf()

  vim.fn.jobstart({
    "flea", "--tui", "--chooser-file", tmp, root,
  }, {
    term = true,
    on_exit = function(_, code)
      vim.schedule(function()
        vim.api.nvim_buf_delete(buf, { force = true })

        if code == 0 and vim.fn.filereadable(tmp) == 1 then
          for _, file in ipairs(vim.fn.readfile(tmp)) do
            vim.cmd.edit(vim.fn.fnameescape(file))
          end
        end

        vim.fn.delete(tmp)
      end)
    end,
  })

  vim.cmd.startinsert()
end, { desc = "Flea file explorer" })












vim.keymap.set("n", "<leader>tn", "<cmd>tab split<CR>",
  { desc = "Open current file in new tab" })

vim.keymap.set("n", "<leader>tr", "<cmd>restart<CR>",
  { desc = "Restart Neovim" })

vim.keymap.set("n", "<leader>tt", "<cmd>tabnew | terminal<CR>",
  { desc = "Terminal in new tab" })

vim.keymap.set("n", "<leader>tb", "<cmd>tabnew<CR>",
  { desc = "Open blank tab" })

vim.keymap.set("n", "<leader>tb", "<cmd>tabnew<CR>",
  { desc = "Open blank tab" })

vim.keymap.set("n", "<leader>ti", function()
  local root = vim.fs.root(0, ".git") or vim.fn.getcwd()
  vim.cmd.tabedit(vim.fn.fnameescape(root .. "/.gitignore"))
end, { desc = "Open project .gitignore" })



local map = vim.keymap.set
local function bookmark(lhs, relative_path)
  map("n", lhs, function()
    local path = vim.fn.expand("~/" .. relative_path)
    vim.cmd.edit(vim.fn.fnameescape(path))
  end, { silent = true, desc = "Edit " .. relative_path })
end

bookmark('rdm', '.README.md')
bookmark('kmp', '.config/nvim/lua/config/keymaps.lua')

bookmark('con', '.config/README.md')
bookmark('occ', '.config/opencode/opencode.json')
bookmark('ocs', '.config/opencode/skills/README.md')
bookmark('cls', '.claude/settings.json')

bookmark('bs1', 'InitJIH/alias.sh')
bookmark('bs2', 'InitJIH/functions.sh')
bookmark('bji', 'InitJIH/README.md')
bookmark('adh', 'HomepageJIH/_quarto.yml')
bookmark('ped', 'HomepageJIH/nonpublic/jobb/peda/abcq.qmd')

bookmark('abc', 'Intweb/Abc/_quarto.yml')
bookmark('amu', 'Intweb/Musikk/_quarto.yml')
bookmark('aba', 'Intweb/Bacheloroppgaven/_quarto.yml')
bookmark('asn', 'Intweb/Skolenokkelen/_quarto.yml')

bookmark('agh', 'Research/Covid19/github.qmd')
bookmark('apm', 'Research/Pandmakro/_quarto.yml')
bookmark('agp', 'Research/AgentRS/Pandmakro/README.md')
bookmark('aco', 'Research/Covid19/_quarto.yml')
bookmark('amd', 'Research/ManifoldDestiny/_quarto.yml')

bookmark('arr', 'Teaching/ReproducibleResearchAI/_quarto.yml')
bookmark('agr', 'Teaching/AgentTA/ReproducibleResearchAI/_quarto.yml')
bookmark('ait', 'Teaching/SFB12614InternationalFinance/_quarto.yml')
bookmark('afi', 'Teaching/SFB30820Finansteori/_quarto.yml')
bookmark('abm', 'Teaching/SFB10916Makrooekonomi/_quarto.yml')
bookmark('ami', 'Teaching/SFB10816Mikrooekonomi/_quarto.yml')
bookmark('apr', 'Teaching/OEKA201ProgrammingWebPage/_quarto.yml')
bookmark('ats', 'Teaching/MSB104TimeSeries/README.md')
bookmark('asu', 'Teaching/OEKA201ProgrammingWebPage/submitted/submgh.sh')
bookmark('apa', 'Teaching/OEKA201/OEKA201AssignmentABCDEF/README.md')
bookmark('apt', 'Teaching/OEKA201/OEKA201SandboxJIH/README.md')
bookmark('aps', 'Teaching/OEKA201/OEKA201SandboxABC/')


local map = vim.keymap.set

-- Project bookmarks ---------------------------------------------------------
-- Use a function so filenames are safely escaped, including spaces.
local function bookmark(lhs, relative_path)
  map("n", lhs, function()
    local path = vim.fn.getcwd() .. "/" .. relative_path
    vim.cmd.edit(vim.fn.fnameescape(path))
  end, { silent = true, desc = "Edit " .. relative_path })
end

bookmark("var", "_variables.yml")
bookmark("rdm", "README.md")



-- Quarto --------------------------------------------------------------------
-- Keep setup in the Quarto plugin configuration if it is already configured there.
local ok_quarto, quarto = pcall(require, "quarto")
if ok_quarto then
  map("n", "<leader>qpi", quarto.quartoPreview, { silent = true, desc = "Quarto preview" })
end
if ok_quarto then
  map("n", "<leader>qpb", function()
    vim.fn.jobstart(
      { "quarto", "preview", ".", "--profile", "bokn" },
      { detach = true }
    )
  end, { silent = true, desc = "Quarto preview (bokn)" })
end
if ok_quarto then
  map("n", "<leader>qpw", function()
    vim.fn.jobstart(
      { "quarto", "preview", ".", "--profile", "html" },
      { detach = true }
    )
  end, { silent = true, desc = "Quarto preview (html)" })
end
if ok_quarto then
  map("n", "<leader>qpf", function()
    vim.cmd("write")
    vim.cmd("!quarto render " .. vim.fn.shellescape(vim.fn.expand("%:p")))
  end, { silent = true, desc = "Quarto render current file" })
end
-- R / Shiny -----------------------------------------------------------------
map("n", "<leader>rq", function()
  local job = vim.b.terminal_job_id
  if not job then
    vim.notify("Current buffer is not an R terminal", vim.log.levels.WARN)
    return
  end
  vim.api.nvim_chan_send(job, "\003")
  vim.defer_fn(function()
    if vim.fn.jobwait({ job }, 0)[1] == -1 then
      vim.api.nvim_chan_send(job, "q()\n")
    end
  end, 300)
end, { desc = "Stop Shiny and quit R" })

map("n", "rais", "<cmd>!Rscript aismt_mdlt.R<CR>", { desc = "Run R script" })

-- Terminal / file manager ---------------------------------------------------
map("n", "ta", "<cmd>belowright split | terminal bash<CR>", { desc = "Bash below" })
map("n", "te", "<cmd>vsplit | terminal bash<CR>", { desc = "Bash right" })
map("n", "fmr", "<cmd>terminal ranger<CR>", { desc = "Ranger" })
map("t", "JJ", "<C-\\><C-n><cmd>close<CR>", { silent = true, desc = "Close terminal window" })
map("t", "JK", "<C-\\><C-n><cmd>bdelete<CR>", { silent = true, desc = "Delete terminal buffer" })
map("t", "JH", "<C-\\><C-n>", { silent = true, desc = "Terminal normal mode" })

-- Sessions ------------------------------------------------------------------
local function session_path()
  return vim.fn.fnameescape(vim.fn.getcwd() .. "/Session.vim")
end
map("n", "seo", function() vim.cmd.edit(session_path()) end, { desc = "Edit Session.vim" })
map("n", "sem", function() vim.cmd("mksession! " .. session_path()) end, { desc = "Save session" })
map("n", "ser", function() vim.cmd("source " .. session_path()) end, { desc = "Restore session" })

-- Clipboard / Git -----------------------------------------------------------
map("n", "cp", function() vim.fn.setreg("+", vim.fn.expand("%")) end, { desc = "Copy buffer path" })
map("n", "cpa", function() vim.fn.setreg("+", vim.fn.expand("%:p")) end, { desc = "Copy absolute path" })
map("n", "gcp", "<cmd>edit .git/config<CR>", { desc = "Git config" })
map("n", "cpr", function()
  vim.fn.setreg("+", vim.fn.expand("%:."))
end, { desc = "Copy relative path" })
map("n", "<leader>r", function()
  vim.cmd.source(vim.env.MYVIMRC)
  vim.notify("Config reloaded")
end, { desc = "Reload Neovim config" })
