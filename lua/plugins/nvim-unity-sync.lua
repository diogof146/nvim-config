return {
	"apyra/nvim-unity-sync",
	ft = "cs",
	config = function()
		-- unity.plugin warns on load when nvim-tree is missing; we use neo-tree, so drop that one message
		local notify = vim.notify
		vim.notify = function(msg, ...)
			if msg ~= "[NvimUnity] Failed to load nvim-tree.api" then
				return notify(msg, ...)
			end
		end
		local ok, unity = pcall(require, "unity.plugin")
		vim.notify = notify
		if not ok then
			error(unity)
		end

		unity.setup()
	end,
}
