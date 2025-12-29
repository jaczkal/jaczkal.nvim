return {
  {
    "jaczkal/wake-nvim",
    -- dir = "/path/to/local/wake-nvim", -- for local testing
    dependencies = { "neovim/nvim-lspconfig" },
    ft = "solidity", -- only load for Solidity files
    config = function()
      local ok, wake = pcall(require, "wake")
      if ok then
        wake.setup({
          autostart = true,
        })
      end
    end,
  },
}