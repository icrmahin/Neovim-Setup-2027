-- Product-engineering workflow additions.
-- Additive only: Omarchy theme symlinks/specs, transparency, clipboard integration,
-- and Omarchy-managed files are intentionally untouched.

return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      -- Primary application stack: TypeScript, React, React Native, Expo, Hono,
      -- tRPC, Drizzle and Zod.
      opts.servers.vtsls = {}
      opts.servers.eslint = {}
      opts.servers.lua_ls = {}
      opts.servers.jsonls = {}
      opts.servers.yamlls = {}
      opts.servers.cssls = {}
      opts.servers.html = {}
      opts.servers.bashls = {}
      opts.servers.dockerls = {}
      opts.servers.taplo = {}
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "bash", "css", "dockerfile", "html", "javascript", "jsdoc", "json", "jsonc",
        "lua", "markdown", "markdown_inline", "regex", "sql", "tsx", "typescript",
        "vim", "vimdoc", "yaml", "toml", "diff", "gitcommit",
      })
    end,
  },
  {
    "mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "vtsls", "eslint-lsp", "lua-language-server", "json-lsp",
        "yaml-language-server", "css-lsp", "html-lsp", "bash-language-server",
        "dockerfile-language-server", "taplo", "prettierd", "stylua",
        "shfmt", "shellcheck",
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
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        javascript = { "eslint_d" },
        javascriptreact = { "eslint_d" },
        typescript = { "eslint_d" },
        typescriptreact = { "eslint_d" },
        json = { "jsonlint" },
        markdown = { "markdownlint" },
        sh = { "shellcheck" },
        bash = { "shellcheck" },
      },
    },
  },
  {
    "folke/trouble.nvim",
    opts = {
      modes = {
        diagnostics = { mode = "diagnostics", preview = { type = "split", relative = "win", position = "right" } },
      },
    },
  },
}
