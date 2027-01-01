return {
  'olimorris/codecompanion.nvim',
  event = 'VeryLazy',
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
    { 'folke/snacks.nvim', optional = true },
    {
      'MeanderingProgrammer/render-markdown.nvim',
      optional = true,
      opts = {
        file_types = { 'codecompanion' },
      },
      ft = { 'codecompanion' },
    },
  },
  opts = function()
    local opts = {
      extensions = {},
    }

    if Core.has 'mcphub.nvim' then
      opts.extensions.mcphub = {
        callback = 'mcphub.extensions.codecompanion',
      }
    end
    return opts
  end,
  keys = {
    { '<leader>a', mode = { 'n', 'v' }, '', desc = '+[A]I' },
    { '<leader>ac', mode = { 'n', 'v' }, '<cmd>CodeCompanionChat Toggle<cr>', desc = '[A]I [C]hat toggle' },
    { '<c-;>', mode = { 'n', 'v', 't' }, '<cmd>CodeCompanionChat Toggle<cr>', desc = '[A]I chat toggle' },
    { '<leader>aC', mode = { 'n', 'v' }, '<cmd>CodeCompanionChat<cr>', desc = '[A]I new [C]hat' },
    { '<leader>aa', mode = { 'n', 'v' }, '<cmd>CodeCompanionAction<cr>', desc = '[A]I [A]ction' },
    {
      '<leader>ai',
      mode = { 'v' },
      function()
        Snacks.input.input({
          prompt = '[AI] Inline: What would you like help with? ',
          win = {
            relative = 'cursor',
            row = -2,
            col = 0,
          },
        }, function(input)
          if input and input ~= '' then
            vim.cmd('CodeCompanion ' .. input)
          else
            vim.notify 'CodeCompanion: No input provided'
          end
        end)
      end,
      desc = '[A]I [I]nline',
    },
    { '<leader>at', mode = { 'n' }, '<cmd>CodeCompanionChat #{buffer}<cr>', desc = '[A]I send [T]his file' },
    { '<leader>at', mode = { 'v' }, '<cmd>CodeCompanionChat Add<cr>', desc = '[A]I add selection ([T]his)' },
    { '<leader>ax', mode = { 'n', 'v' }, '<cmd>CodeCompanion /fix<cr>', desc = '[A]I fi[X]' },
    { '<leader>aT', mode = { 'v' }, '<cmd>CodeCompanion /tests<cr>', desc = '[A]I [T]ests' },
    {
      '<leader>aT',
      mode = { 'n' },
      function()
        vim.cmd '%CodeCompanion /tests'
      end,
      desc = '[A]I [T]ests',
    },
  },
}
