-- Set <space> as the leader key and \ as the local leader
vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

require('core.init').setup {
  colorscheme = 'gruvbox',
  extras = {
    { import = 'plugins.extras.ai.codecompanion' },
    { import = 'plugins.extras.ai.copilot-native' },
    { import = 'plugins.extras.ai.mcphub' },
    { import = 'plugins.extras.editor.hardtime' },
    { import = 'plugins.extras.editor.other' },
    { import = 'plugins.extras.filenavigation.snacks-explorer' },
    { import = 'plugins.extras.formatters.prettier' },
    { import = 'plugins.extras.lang.css' },
    -- TODO: Resolve issues when this is enabled on my Windows machine
    { import = 'plugins.extras.lang.go', enabled = vim.fn.has 'win32' == 0 },
    { import = 'plugins.extras.lang.zig' },
    { import = 'plugins.extras.lang.odin' },
    { import = 'plugins.extras.lang.docker' },
    { import = 'plugins.extras.lang.git' },
    { import = 'plugins.extras.lang.json' },
    { import = 'plugins.extras.lang.yaml' },
    { import = 'plugins.extras.lang.markdown' },
    { import = 'plugins.extras.lang.prisma' },
    { import = 'plugins.extras.lang.rest' },
    { import = 'plugins.extras.lang.rust' },
    { import = 'plugins.extras.lang.sql' },
    { import = 'plugins.extras.lang.terraform' },
    { import = 'plugins.extras.lang.typescript' },
    { import = 'plugins.extras.lang.angular' },
    { import = 'plugins.extras.lang.tailwind' },
    { import = 'plugins.extras.linters.eslint' },
    { import = 'plugins.extras.lang.csharp.roslyn' },
    {
      'MarcusSanchez/crease.nvim',
      event = 'VeryLazy',
      opts = {},
    },
  },
}

-- Set personal options
require 'options'
-- Set personal keymaps
require 'keymaps'
