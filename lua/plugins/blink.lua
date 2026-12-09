return {
	{
		"saghen/blink.cmp",
		build = function()
			require("blink.cmp").build():pwait()
		end,
		event = "BufEnter",
		dependencies = { "saghen/blink.lib" },
		opts = {
			signature = {
				enabled = true,
			},
			completion = {
				list = { selection = { auto_insert = true } },
				menu = {
					draw = {
						treesitter = { "lsp" },
					},
				},
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 200,
				},
				ghost_text = {
					enabled = true,
				},
			},

			sources = {
				default = { "lsp", "path", "snippets" },
				providers = { lsp = { fallbacks = {} } },
			},
			cmdline = { enabled = false },

			keymap = {
				preset = "default",
				["<C-y>"] = { "select_and_accept" },
				["<C-n>"] = { "select_next", "show" },
				["<Up>"] = {},
				["<Down>"] = {},
				["<C-k>"] = {},
			},
		},
	},
}
