-- lua/plugins/rose-pine.lua
return {
	"rose-pine/neovim",
	name = "rose-pine",
	config = function()
		vim.cmd("colorscheme rose-pine-dawn")
	end
}
-- return {
--   "folke/tokyonight.nvim",
--   lazy = false,
--   priority = 1000,
--   opts = { 
--     on_colors = function(colors)
--       colors.bg = "#000000"
--       colors.bg_dark = "#000000"
--     end,
--     -- transparent = true,
--     styles = {
--       -- Background styles. Can be "dark", "transparent" or "normal"
--       sidebars = "transparent",
--       floats = "transparent",
--       },
--     },
--   }
