local parsers = {
  'bash',
  'c',
  'cpp',
  'css',
  'dockerfile',
  'gitignore',
  'go',
  'html',
  'javascript',
  'json',
  'lua',
  'markdown',
  'markdown_inline',
  'python',
  'query',
  'rust',
  'tsx',
  'typescript',
  'vim',
  'vimdoc',
  'yaml',
}

local function textobject_maps()
  local select = require 'nvim-treesitter-textobjects.select'
  local move = require 'nvim-treesitter-textobjects.move'
  local swap = require 'nvim-treesitter-textobjects.swap'

  for keys, query in pairs {
    aa = '@parameter.outer',
    ia = '@parameter.inner',
    af = '@function.outer',
    ['if'] = '@function.inner',
    ac = '@class.outer',
    ic = '@class.inner',
  } do
    vim.keymap.set({ 'x', 'o' }, keys, function()
      select.select_textobject(query, 'textobjects')
    end, { desc = 'Select ' .. query })
  end

  for keys, spec in pairs {
    [']m'] = { move.goto_next_start, '@function.outer' },
    [']]'] = { move.goto_next_start, '@class.outer' },
    [']M'] = { move.goto_next_end, '@function.outer' },
    [']['] = { move.goto_next_end, '@class.outer' },
    ['[m'] = { move.goto_previous_start, '@function.outer' },
    ['[['] = { move.goto_previous_start, '@class.outer' },
    ['[M'] = { move.goto_previous_end, '@function.outer' },
    ['[]'] = { move.goto_previous_end, '@class.outer' },
  } do
    vim.keymap.set({ 'n', 'x', 'o' }, keys, function()
      spec[1](spec[2], 'textobjects')
    end, { desc = 'Move to ' .. spec[2] })
  end

  vim.keymap.set('n', '<leader>a', function()
    swap.swap_next '@parameter.inner'
  end, { desc = 'Swap with next parameter' })
  vim.keymap.set('n', '<leader>A', function()
    swap.swap_previous '@parameter.inner'
  end, { desc = 'Swap with previous parameter' })
end

return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter').install(parsers)

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('abrooks-treesitter', { clear = true }),
        callback = function(args)
          -- Fails when no parser exists for the filetype; leave regex syntax in place then.
          if not pcall(vim.treesitter.start, args.buf) then
            return
          end
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    branch = 'main',
    init = function()
      -- These ftplugins set buffer-local ]] / ]m maps that would shadow the
      -- global textobject maps below. Markdown's are kept: they move between
      -- headings, which these textobjects don't cover.
      vim.g.no_python_maps = true
      vim.g.no_go_maps = true
      vim.g.no_rust_maps = true
      vim.g.no_vim_maps = true
    end,
    config = function()
      require('nvim-treesitter-textobjects').setup {
        select = { lookahead = true },
        move = { set_jumps = true },
      }
      textobject_maps()
    end,
  },
}
