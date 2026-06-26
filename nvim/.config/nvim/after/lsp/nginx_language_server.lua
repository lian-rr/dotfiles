return {
	-- Command to run the language server
	cmd = { "nginx-language-server", "--stdio" },
	-- Filetypes the server should attach to
	filetypes = { "nginx", "nginxconf" },
	-- Root markers to detect project root (optional)
	rootPatterns = { "nginx.conf", ".git", "config/nginx.conf" },
	-- Add capabilities if you use nvim-cmp
	-- capabilities = require('cmp_nvim_lsp').default_capabilities(),
}
