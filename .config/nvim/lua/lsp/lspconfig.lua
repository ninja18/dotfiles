require("lspconfig")

local lsp_ui = require("lsp.on_attach")

vim.lsp.config("*", {
	capabilities = lsp_ui.capabilities,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if client then
			lsp_ui.on_attach(client, args.buf)
		end
	end,
})

vim.lsp.config("basedpyright", {
	settings = {
		basedpyright = {
			analysis = {
				typeCheckingMode = "standard",
				useLibraryCodeForTypes = true,
				autoImportCompletions = true,
				autoSearchPaths = true,
			},
		},
	},
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = { globals = { "vim", "hs" } },
			telemetry = { enable = false },
		},
	},
})

vim.lsp.config("clangd", {
	cmd = { "clangd", "--background-index", "--clang-tidy" },
})

vim.lsp.config("jdtls", {
	root_dir = function(bufnr, on_dir)
		local root = vim.fs.root(bufnr, {
			"mvnw",
			"gradlew",
			"settings.gradle",
			"settings.gradle.kts",
			".git",
		}) or vim.fs.root(bufnr, {
			"build.xml",
			"pom.xml",
			"build.gradle",
			"build.gradle.kts",
		})
		on_dir(root or vim.fn.fnamemodify(vim.api.nvim_buf_get_name(bufnr), ":h"))
	end,
})

vim.lsp.enable({
	"basedpyright",
	"bashls",
	"ts_ls",
	"tailwindcss",
	"cssls",
	"clangd",
	"jdtls",
	"lua_ls",
	"neocmake",
	"texlab",
	"yamlls",
})
