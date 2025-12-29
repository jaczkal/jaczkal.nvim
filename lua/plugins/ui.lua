-- UI components: theme, statusline, tabs, file tree, startup screen

return {
  -- theme
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("kanagawa")

      -- theme toggle: kanagawa lotus (light) <-> wave (dark)
      local function kanagawa_set(theme)
        local ok, kanagawa = pcall(require, "kanagawa")
        if ok then
          kanagawa.setup({ theme = theme })
        end
        vim.cmd.colorscheme("kanagawa")
      end

      local function kanagawa_toggle()
        if vim.o.background == "light" then
          vim.o.background = "dark"
          kanagawa_set("wave")
        else
          vim.o.background = "light"
          kanagawa_set("lotus")
        end
      end

      vim.api.nvim_create_user_command("KanagawaToggle", kanagawa_toggle, {})
      vim.keymap.set("n", "<leader>ut", kanagawa_toggle, { desc = "ui: toggle theme (lotus/wave)" })
    end,
  },

  -- icons for file tree, statusline, etc.
  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- status line at bottom
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({})
    end,
  },

  -- buffer tabs at top
  {
    "akinsho/bufferline.nvim",
    version = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup({})
    end,
  },

  -- indentation guides
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = function()
      require("ibl").setup({})
    end,
  },

  -- file tree sidebar
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({})
    end,
  },

  -- startup screen
  {
    "goolord/alpha-nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")
      dashboard.section.header.val = {
        "     ⣴⣶⣤⡤⠦⣤⣀⣤⠆     ⣈⣭⣿⣶⣿⣦⣼⣆          ",
        "      ⠉⠻⢿⣿⠿⣿⣿⣶⣦⠤⠄⡠⢾⣿⣿⡿⠋⠉⠉⠻⣿⣿⡛⣦       ",
        "            ⠈⢿⣿⣟⠦ ⣾⣿⣿⣷    ⠻⠿⢿⣿⣧⣄     ",
        "             ⣸⣿⣿⢧ ⢻⠻⣿⣿⣷⣄⣀⠄⠢⣀⡀⠈⠙⠿⠄    ",
        "            ⢠⣿⣿⣿⠈    ⣻⣿⣿⣿⣿⣿⣿⣿⣛⣳⣤⣀⣀   ",
        "     ⢠⣧⣶⣥⡤⢄ ⣸⣿⣿⠘  ⢀⣴⣿⣿⡿⠛⣿⣿⣧⠈⢿⠿⠟⠛⠻⠿⠄  ",
        "    ⣰⣿⣿⠛⠻⣿⣿⡦⢹⣿⣷   ⢊⣿⣿⡏  ⢸⣿⣿⡇ ⢀⣠⣄⣾⠄   ",
        "   ⣠⣿⠿⠛ ⢀⣿⣿⣷⠘⢿⣿⣦⡀ ⢸⢿⣿⣿⣄ ⣸⣿⣿⡇⣪⣿⡿⠿⣿⣷⡄  ",
        "   ⠙⠃   ⣼⣿⡟  ⠈⠻⣿⣿⣦⣌⡇⠻⣿⣿⣷⣿⣿⣿ ⣿⣿⡇ ⠛⠻⢷⣄ ",
        "        ⢻⣿⣿⣄   ⠈⠻⣿⣿⣿⣷⣿⣿⣿⣿⣿⡟ ⠫⢿⣿⡆     ",
        "         ⠻⣿⣿⣿⣿⣶⣶⣾⣿⣿⣿⣿⣿⣿⣿⣿⡟⢀⣀⣤⣾⡿⠃     ",
        "                                       ",
        "    ▄   ▄███▄   ████▄     ▄   ▄█ █▀▄▀█ ",
        "     █  █▀   ▀  █   █      █  ██ █ █ █ ",
        " ██   █ ██▄▄    █   █ █     █ ██ █ ▄ █ ",
        " █ █  █ █▄   ▄▀ ▀████  █    █ ▐█ █   █ ",
        " █  █ █ ▀███▀           █  █   ▐    █  ",
        " █   ██                  █▐        ▀   ",
        "                         ▐             ",
        "                                       ",
      }
      dashboard.section.buttons.val = {
        dashboard.button("f", "find file", ":Telescope find_files<CR>"),
        dashboard.button("r", "recent file", ":Telescope oldfiles<CR>"),
        dashboard.button("e", "new file", ":ene <BAR> startinsert <CR>"),
        dashboard.button("q", "quit", ":qa<CR>"),
      }
      alpha.setup(dashboard.config)
    end,
  },
}

