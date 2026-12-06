-- nvim-treesitter-endwise: Auto-add 'end', 'endif', 'done', etc.

return {
	"RRethy/nvim-treesitter-endwise",

	-- No setup needed: attaches automatically to buffers with an active treesitter parser
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
	},
}
