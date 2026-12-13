return {
	"neovim/nvim-lspconfig", -- REQUIRED: for native Neovim LSP integration
	lazy = false, -- REQUIRED: tell lazy.nvim to start this plugin at startup
	dependencies = {
		-- main one
		{
			"ms-jpq/coq_nvim",
			branch = "coq",
			enabled = true,
			show = false,
			--build = ":COQdeps",
		},

		-- 9000+ Snippets
		-- if only it didn't put in the entire WTFPL whenever a capital W is typed
		--{ "ms-jpq/coq.artifacts", branch = "artifacts" },

		-- lua & third party sources -- See https://github.com/ms-jpq/coq.thirdparty
		-- Need to **configure separately**
		{ "ms-jpq/coq.thirdparty", branch = "3p" },
		-- - shell repl
		-- - nvim lua api
		-- - scientific calculator
		-- - comment banner
		-- - etc
	},
	init = function()
		vim.g.coq_settings = {
			-- Your COQ settings here
		}
	end,
	config = function()
		-- Your LSP settings here
		vim.lsp.config("omnisharp", {
			cmd = { "OmniSharp", "--languageserver" },
		})
		vim.lsp.enable("omnisharp")

		vim.lsp.config("clangd", {})
		vim.lsp.enable("clangd")
	end,
}
