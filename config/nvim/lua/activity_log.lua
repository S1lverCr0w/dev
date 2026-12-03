-- activity logs (.txt): make gcc work with // comments, and add gcb to toggle a whole { } block
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("activity-log", { clear = true }),
	pattern = "text",
	callback = function()
		vim.bo.commentstring = "// %s"
		vim.keymap.set("n", "gcb", "vi{gc", { buffer = true, remap = true, desc = "Toggle comment inside { } block" })
	end,
})
