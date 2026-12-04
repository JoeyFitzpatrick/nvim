vim.keymap.set("n", "D", function()
	local line_number = vim.api.nvim_win_get_cursor(0)[1]
	local qflist = vim.fn.getqflist()
	local bufnr = qflist[line_number].bufnr

	vim.cmd(string.format("tab sb %d | Gdiffsplit", bufnr))
end, { desc = "Diff file under cursor" })
