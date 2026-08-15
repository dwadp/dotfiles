return {
  {
    "FelipeLema/cmp-async-path",
    url = "https://github.com/FelipeLema/cmp-async-path.git",
  }, -- Temporary fix until the actual repository gets deleted :')
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    cmd = {
      "MasonToolsInstall",
      "MasonToolsInstallSync",
      "MasonToolsUpdate",
      "MasonToolsUpdateSync",
      "MasonToolsClean",
    },
    config = function()
      require("mason-tool-installer").setup {
        ensure_installed = {
          "goimports",
          "prettier",
          "rustfmt",
          "sql-formatter",
          "ty",
          "ruff",
        },
        auto_update = true,
        run_on_start = true,
      }
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    cmd = { "TSInstall", "TSBufEnable", "TSBufDisable", "TSModuleInfo" },
    build = ":TSUpdate",
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "html",
        "css",
        "go",
        "rust",
        "zig",
        "python",
      },
    },
  },

  {
    "nvim-tree/nvim-tree.lua",
    opts = function()
      local conf = require "nvchad.configs.nvimtree"

      conf.filters = {
        dotfiles = false,
        git_ignored = false,
      }

      conf.git = {
        enable = true,
      }

      return conf
    end,
  },

  {
    "nvim-telescope/telescope.nvim",
    config = function()
      require "configs.telescope"
    end,
  },

  {
    "hrsh7th/nvim-cmp",
    config = function()
      require "configs.cmp"
    end,
  },

  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {}, -- See mappings.lua
  },
}
