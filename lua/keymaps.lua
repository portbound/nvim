vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

vim.keymap.set("n", "<leader>ot", function()
	vim.cmd.vnew()
	vim.cmd.term()
	vim.cmd.wincmd("J")
	vim.api.nvim_win_set_height(0, 10)
	vim.cmd.startinsert()
end, { desc = "[O]pen [T]erminal" })

vim.keymap.set("n", "<leader>ut", ":UndoTree<CR>", { desc = "[U]ndo [T]ree" })

vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- restart neovim
vim.keymap.set("n", "<leader>rr", function()
	local session = vim.fn.stdpath('state') .. '/restart_session.vim'
	vim.cmd('mksession! ' .. vim.fn.fnameescape(session))
	vim.cmd('restart source ' .. vim.fn.fnameescape(session))
end, { desc = 'Restart Neovim' })

-- package management
vim.keymap.set("n", "<leader>pu", ":lua vim.pack.update()<CR>", { desc = "Pack Update" })

-- custom
local function yazi(dir)
	if vim.fn.executable("yazi") == 0 then
		vim.notify("yazi not found on PATH", vim.log.levels.ERROR)
		return
	end

	local chooser = vim.fn.tempname()

	local width   = 600
	local height  = 600

	local buf     = vim.api.nvim_create_buf(false, true) -- unlisted, scratch
	local win     = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width    = width,
		height   = height,
		row      = math.floor((vim.o.lines - height) / 2),
		col      = math.floor((vim.o.columns - width) / 2),
		border   = "rounded",
		style    = "minimal",
	})

	vim.fn.jobstart({ "yazi", "--chooser-file",
		chooser, dir or vim.fn.getcwd() }, {
		term = true,
		on_exit = function()
			vim.api.nvim_win_close(win, true)
			local ok, files = pcall(vim.fn.readfile, chooser)
			os.remove(chooser)
			for _, f in ipairs(ok and files or {}) do
				if f ~= "" then
					vim.cmd.edit(vim.fn.fnameescape(f))
				end
			end
		end,
	})
	vim.cmd.startinsert()
end

vim.keymap.set("n", "<leader>y", function()
	local dir = vim.fn.expand("%:p:h")
	yazi(vim.fn.isdirectory(dir) == 1 and dir or nil)
end, { desc = "Yazi (file dir)" })
