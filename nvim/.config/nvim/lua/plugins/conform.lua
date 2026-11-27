return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>fb",
			function()
				require("conform").format({ async = true })
			end,
			mode = "",
			desc = "Format buffer",
		},
	},
	-- This will provide type hinting with LuaLS
	---@module "conform"
	---@type conform.setupOpts
	opts = {
		-- Define your formatters
		formatters_by_ft = {
			-- Lua
			lua = { "stylua" },

			-- Golang
			go = { "goimports", "gofumpt" },

			-- C/C++
			c = { "clang_format" },
			cpp = { "clang_format" },

			-- Odin
			odin = { "odinfmt" },

			-- JS/TS and friends
			javascript = { "prettierd", "prettier", stop_after_first = true },
			typescript = { "prettierd", "prettier", stop_after_first = true },
			javascriptreact = { "prettierd", "prettier", stop_after_first = true },
			typescriptreact = { "prettierd", "prettier", stop_after_first = true },
			json = { "prettierd", "prettier", stop_after_first = true },
			css = { "prettierd", "prettier", stop_after_first = true },
			html = { "prettierd", "prettier", stop_after_first = true },
			markdown = { "prettierd", "prettier", stop_after_first = true },
			yaml = { "prettierd", "prettier", stop_after_first = true },
			vue = { "prettierd", "prettier", stop_after_first = true },
		},
		-- Set default options
		-- default_format_opts = {
		-- 	lsp_format = "fallback",
		-- },
		-- Set up format-on-save
		format_on_save = function(bufnr)
			local ft = vim.bo[bufnr].filetype
			local prettier_fts = {
				javascript = true,
				typescript = true,
				javascriptreact = true,
				typescriptreact = true,
				vue = true,
				json = true,
				css = true,
				html = true,
				markdown = true,
				yaml = true,
			}
			return {
				timeout_ms = 500,
				lsp_format = prettier_fts[ft] and "never" or "fallback",
				undojoin = true,
			}
		end,
		-- Customize formatters
		formatters = {
			shfmt = {
				append_args = { "-i", "2" },
			},
			odinfmt = {
				command = "odinfmt",
				args = { "-stdin" },
				stdin = true,
			},
		},
	},
	init = function()
		-- If you want the formatexpr, here is the place to set it
		vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
	end,
}
