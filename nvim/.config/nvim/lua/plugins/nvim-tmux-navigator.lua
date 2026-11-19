return {
	"christoomey/vim-tmux-navigator",
	enabled = vim.env.TMUX ~= nil and vim.env.TMUX ~= "",
	config = function()
		vim.keymap.set("n", "<C-h>", ":TmuxNavigateLeft<CR>", { silent = true })
		vim.keymap.set("n", "<C-j>", ":TmuxNavigateDown<CR>", { silent = true })
		vim.keymap.set("n", "<C-k>", ":TmuxNavigateUp<CR>", { silent = true })
		vim.keymap.set("n", "<C-l>", ":TmuxNavigateRight<CR>", { silent = true })
	end,
}
