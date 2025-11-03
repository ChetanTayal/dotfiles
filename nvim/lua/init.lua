require("remap")
require("set")
vim.g.mapleader = " "

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

local opts = {}
local plugins = {
	{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.6",
    name = "telescope",
		dependencies = { "nvim-lua/plenary.nvim" },
	},
	{ "nvim-treesitter/nvim-treesitter", name = "nvim-treesitter" },
	{ "nvim-treesitter/nvim-treesitter-context", name = "treesitter-context" },
	{ "prichrd/netrw.nvim", name = "netrw" },
  {
    "hrsh7th/nvim-cmp",
    dependencies = { "hrsh7th/cmp-path", "hrsh7th/cmp-cmdline"}
  },
  { "saghen/blink.cmp", name = "blink-cmp"},
}


local defaults = { lazy = false}
require("lazy").setup(plugins, opts, defaults)

require("catppuccin").setup({
	flavour = "mocha",
	background = {
		light = "latte",
		dark = "mocha",
	},
	transparent_background = true,
	show_end_of_buffer = true,
	term_colors = true,
	integrations = {
		treesitter = true,
		nvimtree = true,
	},
})

require("nvim-treesitter").setup({
	ensure_installed = { "c", "cpp", "vim", "markdown", "python3" },
	sync_install = false,
	auto_install = true,
	highlight = {
		enable = true,
	},
})

require("blink-cmp").setup({
  fuzzy = { implementation = "lua" },
  sources = { 
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },
  keymap = {
    ["<Tab>"] = {"accept", "fallback"},
    ["<S-Tab>"] = {"select_prev", "fallback"},
    ["<Enter>"] = {"accept", "fallback"}
  },
})

require("treesitter-context").setup({
	enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
	multiwindow = false, -- Enable multiwindow support.
	max_lines = 5, -- How many lines the window should span. Values <= 0 mean no limit.
	min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
	line_numbers = true,
	multiline_threshold = 20, -- Maximum number of lines to show for a single context
	trim_scope = "inner", -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
	
	mode = "cursor", -- Line used to calculate context. Choices: 'cursor', 'topline'
	-- Separator between context and content. Should be a single character string, like '-'.
	-- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
	separator = "",
	zindex = 100, -- The Z-index of the context window
	on_attach = nil -- (fun(buf: integer): boolean) return false to disable attaching
})

require("cmp").setup({
  enable = true,
  snippet = { expand = function(args) luasnip.lsp_expand(args.body) end, }, 
  sources = { { name = 'nvim_lsp' }, {name = "buffer"}, },
})

vim.cmd.colorscheme("catppuccin")

-- require("ccls").setup({lsp = {use_defaults = true}})
-- require("nvim-cmp").setup({ snippet = { expand = function(args) luasnip.lsp_expand(args.body) end, }, sources = { { name = 'nvim_lsp' }, {name = "buffer"}, }, })

vim.lsp.config["cpp"] = {
	-- Command and arguments to start the server.
	cmd = { "ccls" },
	-- Filetypes to automatically attach to.
	filetypes = { "cpp", "c", "cc", "h", "hpp" },
	-- Sets the "root directory" to the parent directory of the file in the
	-- current buffer that contains either a ".luarc.json" or a
	-- ".luarc.jsonc" file. Files that share a root directory will reuse
	-- the connection to the same LSP server.
	root_markers = { ".ccls" },
	-- Specific settings to send to the server. The schema for this is
	-- defined by the server. For example the schema for lua-language-server
	-- can be found here https://raw.githubusercontent.com/LuaLS/vscode-lua/master/setting/schema.json

	on_attach = function()
		vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = 0 })
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = 0 })
		vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, { buffer = 0 })
		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = 0 })
		vim.keymap.set("n", "<leader>dj", vim.diagnostic.goto_next, { buffer = 0 })
		vim.keymap.set("n", "<leader>dk", vim.diagnostic.goto_prev, { buffer = 0 })
		vim.keymap.set("n", "<leader>dl", "<cmd>Telescope diagnostic<CR>", { buffer = 0 })
		vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, { buffer = 0 })
	end,

	settings = {},
}

vim.lsp.config["python"] = {
	-- Command and arguments to start the server.
	cmd = { "pyright" },
	-- Filetypes to automatically attach to.
	filetypes = { "py" },
	-- Sets the "root directory" to the parent directory of the file in the
	-- current buffer that contains either a ".luarc.json" or a
	-- ".luarc.jsonc" file. Files that share a root directory will reuse
	-- the connection to the same LSP server.
	root_markers = { ".ccls" },
	-- Specific settings to send to the server. The schema for this is
	-- defined by the server. For example the schema for lua-language-server
	-- can be found here https://raw.githubusercontent.com/LuaLS/vscode-lua/master/setting/schema.json

	on_attach = function()
		vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = 0 })
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = 0 })
		vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, { buffer = 0 })
		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = 0 })
		vim.keymap.set("n", "<leader>dj", vim.diagnostic.goto_next, { buffer = 0 })
		vim.keymap.set("n", "<leader>dk", vim.diagnostic.goto_prev, { buffer = 0 })
		vim.keymap.set("n", "<leader>dl", "<cmd>Telescope diagnostic<CR>", { buffer = 0 })
		vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, { buffer = 0 })
	end,

	settings = {},
}

vim.diagnostic.config({
	virtual_text = true,
	signs = true,
})

vim.lsp.enable("cpp")

vim.api.nvim_create_autocmd("BufReadPost", {
	callback = function(args)
		local valid_line = vim.fn.line([['"]]) >= 1 and vim.fn.line([['"]]) < vim.fn.line("$")
		local not_commit = vim.b[args.buf].filetype ~= "commit"

		if valid_line and not_commit then
			vim.cmd([[normal! g`"]])
		end
	end,
})

