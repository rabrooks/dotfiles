require("abrooks.core.options")
require("abrooks.core.keymaps")
require("abrooks.core.functions")
require("abrooks.lazy")

vim.api.nvim_create_autocmd('TextYankPost', {
  group = vim.api.nvim_create_augroup('YankHighlight', { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

-- vim: ts=2 sts=2 sw=2 et
