local M = {}

local icons = {
	branch = "\u{e725}",
	clean = "\u{f00c}",
	added = "\u{f067}",
	changed = "\u{f044}",
	removed = "\u{f068}",
	error = "\u{f057}",
	warn = "\u{f071}",
	clock = "\u{f017}",
	lines = "\u{f0cb}",
	modified = "\u{f111}",
}

local colors = {
	File = "#ebdbb2",
	Modified = "#fabd2f",
	Git = "#83a598",
	Clean = "#b8bb26",
	Add = "#b8bb26",
	Change = "#fabd2f",
	Delete = "#fb4934",
	Date = "#928374",
	DiagError = "#fb4934",
	DiagWarn = "#fabd2f",
	Lang = "#8ec07c",
	Lines = "#a89984",
}

function M.highlights()
	local bg = vim.api.nvim_get_hl(0, { name = "StatusLine" }).bg
	bg = bg and string.format("#%06x", bg) or "NONE"
	for name, fg in pairs(colors) do
		vim.api.nvim_set_hl(0, "Sln" .. name, { fg = fg, bg = bg })
	end
end

local function file()
	local name = vim.fn.expand("%:t")
	if name == "" then
		name = "[No Name]"
	end
	local out = "%<" .. "%#SlnFile#" .. name
	if vim.bo.modified then
		out = out .. " %#SlnModified#" .. icons.modified
	end
	return out
end

local function git()
	local head = vim.b.gitsigns_head
	local status = vim.b.gitsigns_status_dict
	local parts = {}
	if head and head ~= "" then
		parts[#parts + 1] = "%#SlnGit#" .. icons.branch .. " " .. head
	end
	if status then
		local added = status.added or 0
		local changed = status.changed or 0
		local removed = status.removed or 0
		if added + changed + removed == 0 then
			parts[#parts + 1] = "%#SlnClean#" .. icons.clean
		else
			if added > 0 then
				parts[#parts + 1] = "%#SlnAdd#" .. icons.added .. added
			end
			if changed > 0 then
				parts[#parts + 1] = "%#SlnChange#" .. icons.changed .. changed
			end
			if removed > 0 then
				parts[#parts + 1] = "%#SlnDelete#" .. icons.removed .. removed
			end
		end
	end
	return table.concat(parts, " ")
end

local function diagnostics()
	local counts = vim.diagnostic.count(0)
	local errors = counts[vim.diagnostic.severity.ERROR] or 0
	local warnings = counts[vim.diagnostic.severity.WARN] or 0
	local parts = {}
	if errors > 0 then
		parts[#parts + 1] = "%#SlnDiagError#" .. icons.error .. errors
	end
	if warnings > 0 then
		parts[#parts + 1] = "%#SlnDiagWarn#" .. icons.warn .. warnings
	end
	return table.concat(parts, " ")
end

local function language()
	local ft = vim.bo.filetype
	if ft == "" then
		return ""
	end
	local icon = ""
	local ok, devicons = pcall(require, "nvim-web-devicons")
	if ok then
		icon = devicons.get_icon_by_filetype(ft, { default = true }) or ""
	end
	return "%#SlnLang#" .. icon .. (icon ~= "" and " " or "") .. ft
end

local function location()
	return "%#SlnLines#" .. icons.lines .. " " .. vim.fn.line(".") .. "/" .. vim.fn.line("$")
end

function M.left()
	local parts = { file(), git(), "%#SlnDate#" .. icons.clock .. " " .. os.date("%Y-%m-%d %H:%M") }
	return table.concat(vim.tbl_filter(function(part)
		return part ~= ""
	end, parts), "  ")
end

function M.right()
	local parts = { diagnostics(), language(), location() }
	return table.concat(vim.tbl_filter(function(part)
		return part ~= ""
	end, parts), "  ")
end

function M.setup()
	M.highlights()
	vim.o.statusline = "%{%v:lua.require'statusline'.left()%}%=%{%v:lua.require'statusline'.right()%}"
	vim.api.nvim_create_autocmd("ColorScheme", {
		group = vim.api.nvim_create_augroup("StatuslineHighlights", {}),
		callback = M.highlights,
	})
	vim.fn.timer_start(60000, function()
		vim.cmd("redrawstatus")
	end, { ["repeat"] = -1 })
end

return M
