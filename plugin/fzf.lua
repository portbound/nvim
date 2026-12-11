vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })
local fz = require("fzf-lua")
fz.setup({
	marks = {
		marks = "^%a$"
	},
	winopts = {
		fullscreen = true,
		preview = {
			scrollbar = false
		}
	},
	actions = {
		files = {
			["default"] = function(selected, opts)
				if #selected > 1 then
					fz.actions.file_sel_to_qf(selected, opts)
					vim.cmd("cclose")
					fz.quickfix()
				else
					fz.actions.file_edit(selected, opts)
				end
			end,
		},
	},
	keymap = {
		fzf = {
			["ctrl-q"] = "select-all+accept",
		}
	},
	buffers = {
		keymap = {
			["ctrl-d"] = "delete",
			["ctrl-x"] = false,
		}
	},
})

fz.register_ui_select()

-- GENERAL --
vim.keymap.set("n", "<leader>q", function()
	fz.quickfix()
end, { desc = "quickfix list" })

vim.keymap.set("n", "<leader>hg", function()
	fz.highlights()
end, { desc = "highlight groups" })

vim.keymap.set("n", "<leader><CR>", function()
	fz.buffers()
end, { desc = "open buffers" })

-- SEARCH --
vim.keymap.set("n", "<leader>sf", function()
	fz.files()
end, { desc = "search files", silent = true })

vim.keymap.set("n", "<leader>sn", function()
	fz.files({ cwd = '/home/portbound/.config/nvim/' })
end, { desc = "search nvim config" })

vim.keymap.set("n", "<leader>sg", function()
	fz.live_grep()
end, { desc = "search grep" })

vim.keymap.set("n", "<leader>sw", function()
	fz.grep_cword()
end, { desc = "search word" })

vim.keymap.set("n", "<leader>s.", function()
	fz.history()
end, { desc = "search history" })

vim.keymap.set("n", "<leader>sh", function()
	fz.helptags()
end, { desc = "search help" })

vim.keymap.set("n", "<leader>sm", function()
	fz.marks()
end, { desc = "search marks" })


-- DIAGNOSTICS --
vim.keymap.set("n", "<leader>d", function()
	fz.diagnostics_document()
end, { desc = "show diagnostics (document)" })

vim.keymap.set("n", "<leader>D", function()
	fz.diagnostics_workspace()
end, { desc = "show diagnostics (workspace)" })

-- LSP --	
vim.keymap.set("n", "<leader>ca", function()
	fz.lsp_code_actions()
end, { desc = "code actions" })

vim.keymap.set("n", "gd", function()
	fz.lsp_definitions()
end, { desc = "goto definition" })

vim.keymap.set("n", "gD", function()
	fz.lsp_declarations()
end, { desc = "goto declaration" })

vim.keymap.set("n", "gi", function()
	fz.lsp_implementations()
end, { desc = "goto implementation" })

vim.keymap.set("n", "gr", function()
	fz.lsp_references()
end, { desc = "goto references" })

vim.keymap.set("n", "gy", function()
	fz.lsp_typedefs()
end, { desc = "goto typedef" })

vim.keymap.set("n", "gs", function()
	fz.lsp_document_symbols()
end, { desc = "goto symbols (document)" })

vim.keymap.set("n", "gS", function()
	fz.lsp_workspace_symbols()
end, { desc = "goto symbols (workspace)" })

vim.keymap.set('n', '<leader>gq', function()
  vim.async.run(function()
    local err = vim.async.await(3, require('gitsigns').setqflist, 'all', { open = false })
    if err then
      error(err, 0)
    end
    vim.async.await(1, vim.schedule) -- make sure we're back on the main loop before opening UI
    fz.quickfix()
  end)
end, { desc = 'Gitsigns hunks to quickfix (no window)' })
