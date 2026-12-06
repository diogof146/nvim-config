-- Copilot plugin

return {
	"zbirenbaum/copilot.lua",
	cmd = "Copilot",
	event = "InsertEnter",
	opts = {
		panel = {
			enabled = false,
			keymap = { open = false },
		},

		suggestion = {
			enabled = true,
			auto_trigger = true,
			keymap = {
				accept = "<M-CR>",
				next = "<M-l>",
				prev = "<M-h>",
				dismiss = "<C-BS>",
			},
		},
		filetypes = { markdown = true, ["*"] = true },
	},
	config = function(_, opts)
		require("copilot").setup(opts)

		-- keep your toggle: Copilot ghost text on => blink ghost text off
		vim.g.ai_completion = true
		vim.keymap.set("n", "<leader>ai", function()
			vim.g.ai_completion = not vim.g.ai_completion
			require("copilot.suggestion").toggle_auto_trigger()
			vim.notify("AI completion " .. (vim.g.ai_completion and "on" or "off"))
		end, { desc = "Toggle AI completion" })
	end,
}
