return {
	{
		"folke/trouble.nvim",
		cmd = "Trouble",
		opts = {},
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown" },
		opts = {},
	},
	{
		"vhyrro/luarocks.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			rocks = { "dkjson", "lua-curl", "nvim-nio", "mimetypes", "xml2lua" }, -- Specify LuaRocks packages to install
		},
	},
	{
		"rest-nvim/rest.nvim",
		build = false,
		dependencies = { "luarocks.nvim", "nvim-neotest/nvim-nio" },
	},
}
