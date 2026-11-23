local INSERTIONS = {
	["<enter>"] = { ocaml = { sig = "end", struct = "end" }, lua = { sig = "end" } },
}

vim.keymap.set("i", "<enter>", function()
	local insertions = INSERTIONS["<enter>"][vim.bo.filetype]
	if not insertions then
		return "<enter>"
	end

	local line = vim.api.nvim_get_current_line()
	local last_word_of_line = line:match("%S+$")

	local is_eol = vim.fn.col(".") >= vim.fn.col("$") - 1
	local insertion = last_word_of_line and insertions[last_word_of_line] or nil
	if is_eol and insertion then
		local cursor = vim.api.nvim_win_get_cursor(0)
		vim.schedule(function()
			vim.api.nvim_buf_set_lines(0, cursor[1], cursor[1], false, { "", insertion })
			vim.api.nvim_win_set_cursor(0, { cursor[1] + 1, cursor[2] })
		end)
	else
		return "<enter>"
	end
end, { expr = true })
