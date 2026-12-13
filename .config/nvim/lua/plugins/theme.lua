-- lua/plugins/rose-pine.lua
-- return {
-- 	"rose-pine/neovim",
-- 	name = "rose-pine",
-- 	config = function()
-- 		vim.cmd("colorscheme rose-pine-dawn")
-- 	end
-- }
return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    -- on_colors = function(c)
    --   c.bg = "#000000"
    --   c.bg_dark = "#000000"
    --   c.bg_sidebar = "#000000"
    --   c.bg_float = "#000000"
    --   c.bg_popup = "#000000"
    --   c.bg_statusline = "#000000"
    --   c.bg_highlight = "#111111"
    --   c.bg_visual = "#222222"
    -- end,
    styles = {
      sidebars = "transparent",
      floats = "transparent",
    },
  },
  config = function(_, opts)
    require("tokyonight").setup(opts)
    vim.cmd("colorscheme tokyonight-night")
  end,
}
