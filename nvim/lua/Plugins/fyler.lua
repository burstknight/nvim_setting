local status, fyler = pcall(require, "fyler")
if not status then
	vim.notify("Not found the plugun: fyler.nvim")
	return
end

fyler.setup({
	kind = "split_left_most",
	extensions = {
		git = {
			enabled = true,
			inline = true,
		},
		watcher = {
			enabled = true,
		},
	},
	integrations = {
		icon = "mini_icons",
	},
	kind_presets = {
		split_left_most = {
			width = "40%",
		},
	},
	ui = {
		indent_guides = true,
	},
	mappings = {
		n = {
			["<C-S>"] = { desc = true },
			["<C-V>"] = { disabled = true },

			["<leader>v"] = {
				action = "select",
				args = { vsplit = true },
				desc = "Open in vertical split",
			},
			["<leader>s"] = {
				action = "select",
				args = { split = true },
				desc = "Open in horizontal spilt",
			},
		},
	},
})

local function check_fyler_finder()
	return vim.bo.filetype ~= "fyler_finder"
end

require("which-key").add({
	{
		"<leader>v",
		desc = "Open in vertical split",
		mode = "n",
		cond = check_fyler_finder,
	},
	{
		"<leader>s",
		desc = "Open in horizontal spilt",
		mode = "n",
		cond = check_fyler_finder,
	},
})
