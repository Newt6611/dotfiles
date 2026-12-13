return {
  {
    'neovim/nvim-lspconfig',
    dependencies = { 'Hoffs/omnisharp-extended-lsp.nvim' },
    ft = { 'c', 'go', 'lua', 'typescript', 'gd', "cs" },
    config = function()
      local omnisharp_cmd = vim.deepcopy(vim.lsp.config.omnisharp.cmd)
      table.insert(omnisharp_cmd, 'RoslynExtensionsOptions:EnableDecompilationSupport=true')
      vim.lsp.config('omnisharp', { cmd = omnisharp_cmd })

      vim.lsp.enable({
        'clangd',
        'solidity_ls_nomicfoundation',
        'gopls',
        'lua_ls',
        'ts_ls',
        'aiken',
        'gdscript',
        'omnisharp',
      })
    end,

    keys = {
      {
        'gd',
        function()
          if #vim.lsp.get_clients({ bufnr = 0, name = 'omnisharp' }) > 0 then
            require('omnisharp_extended').lsp_definition()
          else
            require('snacks').picker.lsp_definitions()
          end
        end,
        desc = 'Go to definition (LSP)',
      },
      {
        'K',
        vim.lsp.buf.hover,
        desc = 'Show hover documentation',
      },
      {
        '<C-k>',
        vim.lsp.buf.code_action,
        desc = 'Code action',
      },
      {
        'grr',
        function() require('snacks').picker.lsp_references() end,
        desc = 'Find references (LSP)',
      },
      {
        'rn',
        vim.lsp.buf.rename,
        desc = 'Rename symbol',
      },
      {
        'gt',
        function() require('snacks').picker.lsp_type_definitions() end,
        desc = 'Go to type definition (LSP)',
      },
      {
        '<leader>ft',
        vim.lsp.buf.format,
        desc = 'Format buffer',
      },
      {
        '<leader>ff',
        function() require('snacks').picker.lsp_implementations() end,
        desc = 'Go to implementation (LSP)',
      },
      {
        'gi',
        function()
          require('snacks').picker.lsp_declarations()
        end,
        desc = 'Go to declaration/header (LSP)',
      },
    },
  },
}
