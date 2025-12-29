pcall(function()
  vim.loader.enable()
end)

require("config.lazy")
require("plugins.wake")

-- suppress some custom stuff
require("wake").setup({
  watch_files = false,
})

--- KEYMAPS ---
vim.keymap.set("n", "<leader>t", "<cmd>ToggleTerm<cr>", { desc = "terminal: toggle", silent = true })
vim.keymap.set("t", "<leader>t", "<C-\\><C-n><cmd>ToggleTerm<cr>", { desc = "terminal: toggle", silent = true })

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local opts = { buffer = ev.buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "gh", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
  end,
})

require("goto-preview").setup({ border = "single" })
vim.keymap.set("n", "gp", require("goto-preview").goto_preview_definition, { desc = "peek definition" })
vim.keymap.set("n", "gpp", require("goto-preview").close_all_win, { desc = "close peek windows" })
vim.keymap.set("n", "gpi", require("goto-preview").goto_preview_implementation, { desc = "peek implementation" })
vim.keymap.set("n", "gpr", require("goto-preview").goto_preview_references, { desc = "peek references" })