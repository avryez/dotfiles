
local ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
local capabilities = ok and cmp_nvim_lsp.default_capabilities() or {}

-- Apply keymaps to every LSP client that attaches, not just lua_ls
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local opts = { noremap = true, silent = true, buffer = args.buf }
        local keymap = vim.keymap.set
        keymap("n", "gd", vim.lsp.buf.definition, opts)
        keymap("n", "K", vim.lsp.buf.hover, opts)
        keymap("n", "gr", vim.lsp.buf.references, opts)
        keymap("n", "<leader>rn", vim.lsp.buf.rename, opts)
        keymap("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    end,
})

-- Explicit config for Lua LS
vim.lsp.config("lua_ls", {
    capabilities = capabilities,
    root_dir = function() return vim.loop.cwd() end,  -- force cwd
    settings = {
        Lua = {
            diagnostics = { globals = { "vim" } },
            workspace = { checkThirdParty = false },
        },
    },
})

-- Default capabilities for all other servers
vim.lsp.config("*", { capabilities = capabilities })

-- Enable all servers
vim.lsp.enable("lua_ls")
vim.lsp.enable("pyright")
vim.lsp.enable("clangd")
vim.lsp.enable("html")
vim.lsp.enable("cssls")
vim.lsp.enable("ts_ls")
vim.lsp.enable("eslint")
vim.lsp.enable("emmet_ls")

-- Show diagnostic popup automatically when cursor rests on a line
vim.o.updatetime = 300
vim.api.nvim_create_autocmd("CursorHold", {
    callback = function()
        vim.diagnostic.open_float(nil, { focus = false })
    end,
})

-- Manual peek + jump between diagnostics
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show line diagnostics" })
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

