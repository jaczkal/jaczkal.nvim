-- syntax highlighting with treesitter
-- docs: https://github.com/nvim-treesitter/nvim-treesitter

return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      vim.defer_fn(function()
        local ok, ts = pcall(require, "nvim-treesitter")
        if not ok then
          return
        end

        ts.setup({
          ensure_installed = {
            "lua",
            "vim",
            "vimdoc",
            "query",
            "python",
            "solidity",
          },
          auto_install = true,
          highlight = {
            enable = true,
            additional_vim_regex_highlighting = false,
          },
          indent = { enable = true },
        })

        ------------------------------------------------------------------------------------------
        -- Special handling for Solidity files
        -- This addresses the issue where syntax highlighting is missing for the first opened file
        ------------------------------------------------------------------------------------------

        -- Helper function to attach treesitter to a buffer
        local function try_attach_treesitter(buf)
          if not vim.api.nvim_buf_is_loaded(buf) or vim.bo[buf].buftype ~= "" then
            return
          end
          local ft = vim.bo[buf].filetype
          if ft ~= "" and ft ~= "alpha" then
            if pcall(vim.treesitter.language.add, ft) then
              pcall(vim.treesitter.start, buf)
            end
          end
        end

        -- Background checker: finds .sol files and ensures they have treesitter
        local function check_solidity_buffers()
          for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buftype == "" then
              local bufname = vim.api.nvim_buf_get_name(buf)
              if bufname ~= "" and bufname:match("%.sol$") then
                if vim.bo[buf].filetype ~= "solidity" then
                  vim.bo[buf].filetype = "solidity"
                end
                try_attach_treesitter(buf)
              end
            end
          end
          vim.defer_fn(check_solidity_buffers, 3000)
        end

        -- aggresive checking for speed
        vim.defer_fn(check_solidity_buffers, 500)
        vim.defer_fn(check_solidity_buffers, 2000)
        vim.defer_fn(check_solidity_buffers, 5000)
      end, 100)
    end,
  },
}

