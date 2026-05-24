return {
  {
    'tpope/vim-fugitive',
    keys = {
      { '<leader>gg', '<cmd>Git<cr>', desc = 'Open Fugitive' },
      { '<leader>dv', '<cmd>Gvdiffsplit<cr>', desc = 'Open Fugitive Verticle Diff Split' },
    },
  },
  {
    'tpope/vim-rhubarb',
  },
  {
    "rbong/vim-flog",
    lazy = false,
    cmd = { "Flog", "Flogsplit", "Floggit" },
    dependencies = {
      "tpope/vim-fugitive",
    },
    keys = {
      { '<leader>gl', '<cmd>Flog<cr>', desc = 'Open Flog' },
    }
  },
}
