return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").setup()

			-- On the `main` branch, parsers are installed explicitly (not via
			-- an `ensure_installed` option in setup()).
			require("nvim-treesitter").install({
				"c",
				"cpp",
				"lua",
				"go",
				"gomod",
				"gosum",
				"gowork",
				"sql",
				"tsx",
				"javascript",
				"typescript",
				"zig",
				"templ",
				"json",
				"comment",
				"vue",
				"odin",
			})

			-- On the `main` branch, highlighting/indent are not enabled by an
			-- option either: start treesitter per-buffer on FileType.
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("UserTreesitter", {}),
				callback = function(args)
					-- pcall so filetypes without an installed parser are skipped
					-- silently instead of throwing.
					if pcall(vim.treesitter.start, args.buf) then
						vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})
		end,
	},
	{
		"JoosepAlviste/nvim-ts-context-commentstring",
		lazy = false,
		config = function()
			vim.g.skip_ts_context_commentstring_module = true
			require("ts_context_commentstring").setup({
				enable_autocmd = false,
			})
			local get_option = vim.filetype.get_option
			vim.filetype.get_option = function(filetype, option)
				if option ~= "commentstring" then
					return get_option(filetype, option)
				end
				return require("ts_context_commentstring.internal").calculate_commentstring()
					or get_option(filetype, option)
			end
		end,
	},
}
