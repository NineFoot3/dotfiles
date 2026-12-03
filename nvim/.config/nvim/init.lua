-- Line numbers: real number on the cursor line, distance from the cursor on the others
vim.opt.number = true
vim.opt.relativenumber = true
-- Clipboard: to system by default
vim.opt.clipboard = "unnamedplus"
-- TOML's ftplugin doesn't continue comments; make it match sh/conf/yaml
vim.api.nvim_create_autocmd("FileType", {
  pattern = "toml",
  callback = function()
    vim.opt_local.formatoptions:append("ro")
  end,
})
