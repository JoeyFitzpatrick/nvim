local FILETYPE_INSERTIONS = {
	["<enter>"] = { ocaml = { sig = "end", struct = "end", ["(*"] = "*)" }, lua = { sig = "end" } },
}

local PAIR_INSERTIONS = {
	["{"] = "}",
	["["] = "]",
	["("] = ")",
}

local function indent_unit()
	if vim.bo.expandtab then
		return string.rep(" ", vim.fn.shiftwidth())
	end
	return "\t"
end

local function insert_block(closing)
	local row = vim.api.nvim_win_get_cursor(0)[1]
	local indent = vim.api.nvim_get_current_line():match("^%s*")
	local body = indent .. indent_unit()
	vim.schedule(function()
		vim.api.nvim_buf_set_lines(0, row, row, false, { body, indent .. closing })
		vim.api.nvim_win_set_cursor(0, { row + 1, #body })
	end)
	return ""
end

vim.keymap.set("i", "<enter>", function()
	local is_eol = vim.fn.col(".") >= vim.fn.col("$") - 1
	if not is_eol then
		return "<enter>"
	end

	local line = vim.api.nvim_get_current_line()
	local last_word_of_line = line:match("%S+$")
	local last_char_of_line = line:sub(-1)

	local filetype_insertions = FILETYPE_INSERTIONS["<enter>"][vim.bo.filetype]
	local pair_insertion = PAIR_INSERTIONS[last_char_of_line]

	if not filetype_insertions and not pair_insertion then
		return "<enter>"
	end

	local filetype_insertion = last_word_of_line and filetype_insertions and filetype_insertions[last_word_of_line]
		or nil
	if filetype_insertion then
		return insert_block(filetype_insertion)
	elseif pair_insertion then
		return insert_block(pair_insertion)
	end
	return "<enter>"
end, { expr = true })
