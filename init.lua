vim.o.number = true         -- Numbering lines
vim.o.relativenumber = true -- Numbering relative to current line
vim.o.signcolumn = "yes"
vim.o.wrap = false          -- Visual wrapping of long lines
vim.o.tabstop = 4           -- Length of `Tab` in spaces
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.cursorcolumn = false
vim.o.ignorecase = true
vim.o.smartindent = true
vim.o.termguicolors = true
vim.o.undofile = true
vim.o.incsearch = true
vim.o.swapfile = false      -- If neovim should create a swapfile
vim.g.mapleader = " "       -- Mapping a leader
vim.o.winborder = "rounded" -- Borders of windows like in LSP hover, see also "double" value

vim.api.nvim_create_autocmd("FileType", {
  pattern = "cs",
  callback = function()
    vim.bo.tabstop = 4
    vim.bo.shiftwidth = 4
    vim.bo.expandtab = true
  end,
})

-- SYNTAX: vim.keymap.set('mode', 'shortcut', 'command')
vim.keymap.set('n', '<leader>o', ":update<CR> :source<CR>") -- Save (if not saved) and update the file
vim.keymap.set('n', '<leader>w', ":write<CR>")              -- Write the file
vim.keymap.set('n', '<leader>q', ":q<CR>")                  -- Quit the file

vim.keymap.set({ 'n', 'v', 'x' }, '<leader>y', '"+y<CR>')
vim.keymap.set({ 'n', 'v', 'x' }, '<leader>d', '"+d<CR>')

vim.keymap.set({"n", "v"}, '<Tab>', ":bnext<CR>", { silent = true, desc = "Next buffer" })
vim.keymap.set({"n", "v"}, '<S-Tab>', ":bprev<CR>", { silent = true, desc = "Prev buffer" })
vim.keymap.set({"n", "v"}, '<S-d>', ":bdelete<CR>", { silent = true, desc = "Delete buffer" })

-- I dont use this, since I use tabs
-- vim.keymap.set({ 'n', 'v', 'x' }, '<leader>s', ':e #<CR>')  -- Switch to alternate file (recently opened)
-- vim.keymap.set({ 'n', 'v', 'x' }, '<leader>S', ':sf #<CR>') -- The same as above, but instead of switching, it splits the screen horizontally


-- Add bin/ directory to vim's PATH
vim.env.PATH = vim.fn.stdpath("config") .. "/bin:" .. vim.env.PATH

vim.g.vimtex_view_method = "sioyek" -- Or "zathura" / "sioyek" / "skim"
vim.g.vimtex_compiler_method = "latexmk"
vim.g.vimtex_complete_enabled = 1

vim.g.vimtex_compiler_latexmk = {
  continuous = 1,
  background = 1,
  options = {
    -- "-sandbox",
    "-synctex=1",
    "-interaction=nonstopmode",
    "-file-line-error",
  },
}

vim.pack.add({
	{ src = "https://github.com/vague2k/vague.nvim" },		-- Colorscheme
	{ src = "https://github.com/rebelot/kanagawa.nvim" },	-- Colorscheme
	{ src = "https://github.com/folke/tokyonight.nvim" },	-- Colorscheme
	{ src = "https://github.com/catppuccin/nvim" },			-- Colorscheme
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter",          version = "main" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" },      -- Some async library for neovim lua.
	{ src = "https://github.com/MunifTanjim/nui.nvim" },       -- This is an UI tool for nvim, higly customizable, may be used by another exts.
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" }, -- This is a pack of icons for file explorers, trees, etc.
	{ src = "https://github.com/nvim-telescope/telescope.nvim",          version = "0.1.8" },
	{ src = "https://github.com/nvim-telescope/telescope-ui-select.nvim" },
	{ src = "https://github.com/LinArcX/telescope-env.nvim" },  -- Displays current environmental variables with `:Telescope env` command
	{ src = "https://github.com/aznhe21/actions-preview.nvim" }, -- Preview on action on binding
	{ src = "https://github.com/numToStr/Comment.nvim" },       -- Commenting on 'gc'
	{ src = "https://github.com/nvimtools/none-ls.nvim" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://github.com/folke/which-key.nvim" },
	{ src = "https://github.com/akinsho/bufferline.nvim" },
	{ src = "https://github.com/hrsh7th/nvim-cmp" },
	{ src = "https://github.com/hrsh7th/cmp-path" },
	{ src = "https://github.com/hrsh7th/cmp-buffer" },
	{ src = "https://github.com/hrsh7th/cmp-nvim-lsp" },
    { src = "https://github.com/hrsh7th/cmp-omni" },
	{ src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
	{ src = "https://github.com/L3MON4D3/LuaSnip" },
	{ src = "https://github.com/windwp/nvim-autopairs" },
	{ src = "https://github.com/kawre/leetcode.nvim", build = ":TSUpdate html"},
    { src = "https://github.com/lervag/vimtex"}
})

require "oil".setup()
-- nvim-treesitter (main branch): parsers are installed explicitly and
-- highlighting is started per filetype (needs `tree-sitter` CLI + C compiler).
local ts_parsers = { "python", "cpp", "rust", "haskell", "cuda", "lua", "markdown", "markdown_inline", "html" }
require "nvim-treesitter".install(ts_parsers)
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "python", "cpp", "rust", "haskell", "cuda", "lua", "markdown", "html" },
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})

require "bufferline".setup{}

require "null-ls".setup({
	require "custom.configs.null-ls"
})

require "nvim-autopairs".setup({
  event = "InsertEnter",
  config = true
})

local cmp = require "cmp"
cmp.setup({
  completion = {
    completeopt = 'menu,menuone,noinsert'
  },
  sources = cmp.config.sources({
    { name = 'omni' },
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
    { name = 'path' },
    { name = 'buffer', keyword_length = 3 },
  }),
  mapping = cmp.mapping.preset.insert({
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }), -- confirm selection
    ['<Tab>'] = cmp.mapping.select_next_item(),
    ['<S-Tab>'] = cmp.mapping.select_prev_item(),
  }),
})

require "bufferline".setup({
  options = {
	modified_icon = "●"
  },
})

vim.keymap.set('n', '<leader>e', ':Oil<CR>')

-- require "vimtex".setup({
--   lazy = false,
--   init = function()
--     -- Set your PDF viewer (change to 'sioyek' or 'skim' if on macOS)
--     vim.g.vimtex_view_method = "zathura"
--     -- Tell Vimtex to compile to PDF automatically on file save (.tex)
--     vim.g.vimtex_compiler_method = "latexmk"
--     -- Ensure continuous compilation is turned on
--     vim.g.vimtex_compiler_latexmk = {
--       continuous = 1,
--       background = 1,
--       options = {
--         "-sandbox",
--         "-synctex=1",
--         "-interaction=nonstopmode",
--         "-file-line-error",
--       },
--     }
--   end
-- })

-- LSP configuration:

-- For now I dont use the below, since I have cmp
-- doing all the work, but leave it here.
--
-- vim.api.nvim_create_autocmd('LspAttach', {
-- 	callback = function(ev)
-- 		local client = vim.lsp.get_client_by_id(ev.data.client_id)
-- 		if client:supports_method('textDocument/completion') then
-- 			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
-- 		end
-- 	end,
-- })
-- vim.cmd("set completeopt+=noselect")


-- LSP predefined bindings:
-- K								- LSP hover
-- Ctrl + w + d			- Diagnostic on hover

local lsps = { "lua_ls", "clangd", "pyright", "hls", "rust_analyzer", "glsl_analyzer" }
vim.lsp.enable(lsps)

-- clangd (C++ / CUDA). Finds <root>/build/compile_commands.json on its own (CMake exports it).
-- CUDA specifics (nvcc -> clang flag translation, CUDA 13 shims) live in
-- ~/.config/nvim/clangd/config.yaml, symlinked to ~/.config/clangd/config.yaml.
vim.lsp.config("clangd", {
	cmd = {
		"clangd",
		"--background-index",
		"--query-driver=/usr/bin/*,/usr/local/cuda/bin/nvcc",
		"--header-insertion=iwyu",
		"--completion-style=detailed",
		"--clang-tidy=false",
	},
	filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto" },
	root_markers = { "compile_commands.json", ".clangd", "CMakeLists.txt", ".git" },
	capabilities = require("cmp_nvim_lsp").default_capabilities(),
})
for _, lsp in ipairs(lsps) do
	vim.lsp.config(lsp, {
		settings = {
			Lua = {
				workspace = {
					library = vim.api.nvim_get_runtime_file("", true),
				}
			}
		}
	})
end

-- glsl_analyzer sends JSON `null` for optional completion fields (labelDetails,
-- documentation, ...) and string `kind`s ("variable") instead of numbers.
-- `null` decodes to vim.NIL (truthy), which crashes nvim-cmp while typing
-- ("entry.lua:332: attempt to index vim.NIL"). Sanitize the responses.
local function strip_nil(v)
	if v == vim.NIL then return nil end
	if type(v) == "table" then
		for k, x in pairs(v) do v[k] = strip_nil(x) end
	end
	return v
end

local function fix_completion_item(item)
	if type(item.kind) == "string" then
		local name = item.kind:sub(1, 1):upper() .. item.kind:sub(2)
		item.kind = vim.lsp.protocol.CompletionItemKind[name]
		if type(item.kind) ~= "number" then item.kind = nil end
	end
	return item
end

vim.lsp.config("glsl_analyzer", {
	on_init = function(client)
		local request = client.request
		client.request = function(self, method, params, handler, bufnr)
			if handler and (method == "textDocument/completion" or method == "completionItem/resolve") then
				local orig_handler = handler
				handler = function(err, result, ctx, cfg)
					result = strip_nil(result)
					if type(result) == "table" then
						if method == "completionItem/resolve" then
							fix_completion_item(result)
						else
							for _, item in ipairs(result.items or result) do fix_completion_item(item) end
						end
					end
					return orig_handler(err, result, ctx, cfg)
				end
			end
			return request(self, method, params, handler, bufnr)
		end
	end,
})

-- BEGIN OMNISHARP
local pid = vim.fn.getpid()
local omnisharp_bin = "/usr/local/bin/omnisharp-roslyn/OmniSharp.dll"

-- local on_attach = function(client, bufnr)
--   vim.bo[bufnr].omnifunc = 'v:lua.vim.lsp.omnifunc'
--
--   local opts = { noremap = true, silent = true, buffer = bufnr }
--   vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
--   vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
--   vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
--   vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
--   vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
--   vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, opts)
--   vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, opts)
--   vim.keymap.set('n', '<space>wl', function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end, opts)
--   vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, opts)
--   vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, opts)
--   vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, opts)
--   vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
--   vim.keymap.set('n', '<space>f', vim.lsp.buf.format, opts)
-- end

local capabilities = require'cmp_nvim_lsp'.default_capabilities()

vim.lsp.config('omnisharp', {
    cmd = { "dotnet", omnisharp_bin, "--languageserver", "--hostPID", tostring(pid) },
    -- on_attach = on_attach,
    capabilities = capabilities,
    filetypes = { 'cs', 'vb' },
    root_markers = { '*.sln', '*.csproj', '.git' },
})
vim.lsp.enable('omnisharp')

-- END OMNISHARP

-- vim.lsp.config("pyright", {
--   settings = {
-- 	Lua = {
-- 		workspace = {
-- 			library = vim.api.nvim_get_runtime_file("", true),
-- 		}
-- 	},
--     python = {
--       analysis = {
--         stubPath = vim.fn.expand("~/.local/share/python-stubs"),
--         typeCheckingMode = "basic",
--       }
--     }
--   }
-- })
vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format)

vim.cmd("colorscheme kanagawa")
-- vim.cmd(":hi statusline guibg=NONE")


-- Telscope configuration
local previewers = require("telescope.previewers")
local telescope = require("telescope")

-- local function lsp_ref_previewer()
--   return previewers.new_buffer_previewer({
--     define_preview = function(self, entry, status)
--       previewers.buffer_previewer_maker(entry[1], self.state.bufnr, {
--         winid = self.state.winid,
--       })
--
--       local filepath =
--         entry.filename
--         or entry.path
--         or (type(entry.value) == "table" and entry.value.filename)
--         or ""
--
-- 	  local rel = vim.fn.fnamemodify(filepath, ":.")
--
--       vim.api.nvim_buf_set_lines(self.state.bufnr, 0, 0, false, {
--         "Path: " .. rel,
--         string.rep("─", 60),
--       })
--     end,
--   })
-- end
local function commits_previewer()
  return previewers.new_termopen_previewer({
    get_command = function(entry)
      local sha = entry.value
      return {
        "sh", "-c",
        table.concat({
          "echo '----------------------------------------------------'",
          "echo 'Commit:      " .. sha .. "'",
          "echo 'Author:      '$(git show -s --format=%an " .. sha .. ")",
          "echo 'Date:        '$(git show -s --format=%ad " .. sha .. ")",
          "echo 'Message:     '$(git show -s --format=%s " .. sha .. ")",
          "echo '----------------------------------------------------'",
          "echo",
          "git show --patch " .. sha
        }, " && ")
      }
    end,
  })
end
telescope.setup({
	defaults = {
		preview = { treesitter = false },
		color_devicons = true,
		sorting_strategy = "ascending",
		borderchars = {
			"─", -- top
			"│", -- right
			"─", -- bottom
			"│", -- left
			"┌", -- top-left
			"┐", -- top-right
			"┘", -- bottom-right
			"└", -- bottom-left
		},
		path_displays = { "smart" },
		layout_config = {
			height = 100,
			width = 400,
			prompt_position = "top",
			preview_cutoff = 40,
		}
	},
    pickers = {
      git_bcommits = {
		previewer=commits_previewer()
      },
      git_commits = {
		previewer=commits_previewer()
      },
		--  lsp_references = {
		-- previewer = lsp_ref_previewer()
		--     },
    },
})
telescope.load_extension("ui-select")

require("actions-preview").setup {
	backend = { "telescope" },
	extensions = { "env" },
	telescope = vim.tbl_extend(
		"force",
		require("telescope.themes").get_dropdown(), {}
	)
}

local builtin = require("telescope.builtin")

-- Telescope and actions-preview bindings:
vim.keymap.set({ "n" }, "<leader>f", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set({ "n" }, "<leader>g", builtin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set({ "n" }, "<leader>sp", require('telescope.builtin').resume)
vim.keymap.set({ "n" }, "<leader>b", builtin.buffers, { desc = "Telescope buffers" })
vim.keymap.set({ "n" }, "<leader>si", builtin.grep_string, { desc = "Telescope live string" })
vim.keymap.set({ "n" }, "<leader>so", builtin.oldfiles, { desc = "Telescope buffers" })
vim.keymap.set({ "n" }, "<leader>sh", builtin.help_tags, { desc = "Telescope help tags" })
vim.keymap.set({ "n" }, "<leader>sm", builtin.man_pages, { desc = "Telescope man pages" })
vim.keymap.set({ "n" }, "<leader>sr", builtin.lsp_references, { desc = "Telescope lsp_references" })
vim.keymap.set({ "n" }, "<leader>st", builtin.builtin, { desc = "Telescope builtin" })
vim.keymap.set({ "n" }, "<leader>sd", builtin.registers, { desc = "Telescope registers" })
vim.keymap.set({ "n" }, "<leader>sc", builtin.git_bcommits, { desc = "Telescope git_bcommits" })
vim.keymap.set({ "n" }, "<leader>sl", builtin.git_commits, { desc = "Telescope git_commits" })
vim.keymap.set({ "n" }, "<leader>se", "<cmd>Telescope env<cr>", { desc = "Telescope envs" })
vim.keymap.set({ "n" }, "<leader>sa", require("actions-preview").code_actions)
vim.keymap.set({ "n" }, 'gr', vim.lsp.buf.references, { noremap = true, silent = true })
vim.keymap.set({ "n" }, 'gd', vim.lsp.buf.definition, { noremap = true, silent = true })
vim.keymap.set({ "n" }, 'gD', vim.lsp.buf.declaration, { noremap = true, silent = true })
vim.keymap.set({ "n" }, 'gi', vim.lsp.buf.implementation, { noremap = true, silent = true })
vim.keymap.set({ "n" }, 'gt', vim.lsp.buf.type_definition, { noremap = true, silent = true })
vim.keymap.set({ "n" }, 'K', vim.lsp.buf.hover, { noremap = true, silent = true })
vim.keymap.set({ "n" }, '<C-k>', vim.lsp.buf.signature_help, { noremap = true, silent = true })
vim.keymap.set({ "n" }, '<leader>F', vim.lsp.buf.format, { noremap = true, silent = true })


  -- vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
  -- vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
  -- vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
  -- vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
  -- vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
  -- vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, opts)
  -- vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, opts)
  -- vim.keymap.set('n', '<space>wl', function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end, opts)
  -- vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, opts)
  -- vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, opts)
  -- vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, opts)
  -- vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
  -- vim.keymap.set('n', '<space>f', vim.lsp.buf.format, opts)

require "lualine".setup {
	options = {
		theme = 'everforest', -- pick your theme here
		section_separators = '',
		component_separators = '',
	},
	sections = {
		lualine_a = {
			{
				'buffers',
				show_filename_only = false
			}
		}
	}
}

require "leetcode".setup {
  lang = "cpp",
  storage = {
    home = vim.fn.stdpath("data") .. "/leetcode",
    cache = vim.fn.stdpath("cache") .. "/leetcode",
  },
}

-- Custom script for markdown preview in browser...

vim.api.nvim_create_user_command("NvPreview", function()
    vim.cmd("write")

    local script = vim.fn.stdpath("config") .. "/scripts/markdown_preview.sh"
    local file = vim.fn.expand("%:p")

    vim.fn.jobstart({ script, file }, {
        detach = true,
    })
end, {})

vim.keymap.set("n", "<leader>mp", "<cmd>NvPreview<CR>", {
    desc = "Preview Markdown",
})

