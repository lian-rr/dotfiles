return {
	"baggiponte/rex-navigator.nvim",
	main = "rex-navigator",
	lazy = false,
	init = function()
		if vim.env.REX_SESSION or not vim.env.REX_BLOCK then
			return
		end
		local rex = vim.env.REX_BIN_DIR and vim.env.REX_BIN_DIR .. "/rex" or "rex"
		local result = vim.system({ rex, "block", "inspect", vim.env.REX_BLOCK, "--json" }, { text = true }):wait()
		if result.code ~= 0 then
			return
		end
		local ok, block = pcall(vim.json.decode, result.stdout)
		if ok and block and block.session_id then
			vim.env.REX_SESSION = block.session_id
		end
	end,
	opts = {},
}
