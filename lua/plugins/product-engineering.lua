-- Product-engineering workflow additions.
-- Intentionally additive: Omarchy theme symlinks, theme specs, transparency,
-- clipboard integration, and Omarchy-managed files are not touched.

return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}

      -- TypeScript covers React, React Native, Expo, Hono, tRPC, Drizzle, and Zod.
      opts.servers.vtsls = {}
      opts.servers.eslint = {}
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "bash",
        "css",
        "dockerfile",
        "html",
        "javascript",
        "json",
        "jsonc",
        "lua",
        "markdown",
        "markdown_inline",
        "sql",
        "tsx",
        "typescript",
        "yaml",
      })
    end,
  },

  {
    "mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "prettierd",
        "stylua",
        "shfmt",
        "shellcheck",
      })
    end,
  },

  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}

      opts.formatters_by_ft = vim.tbl_deep_extend("force", opts.formatters_by_ft, {
        javascript = { "prettierd" },
        javascriptreact = { "prettierd" },
        json = { "prettierd" },
        jsonc = { "prettierd" },
        typescript = { "prettierd" },
        typescriptreact = { "prettierd" },
        css = { "prettierd" },
        html = { "prettierd" },
        markdown = { "prettierd" },
        yaml = { "prettierd" },
        lua = { "stylua" },
        sh = { "shfmt" },
        bash = { "shfmt" },
      })
    end,
  },
}
