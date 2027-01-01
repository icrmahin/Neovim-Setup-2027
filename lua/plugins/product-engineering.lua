-- Product-engineering workflow additions.
-- Additive only: Omarchy theme symlinks/specs, transparency, clipboard integration,
-- and Omarchy-managed files are intentionally untouched.

return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}

      -- First-class TypeScript / JavaScript support.
      opts.servers.vtsls = {}
      opts.servers.eslint = {}

      -- Backend and systems languages.
      opts.servers.gopls = {}
      opts.servers.rust_analyzer = {}
      opts.servers.pyright = {}
      opts.servers.ruff = {}

      -- Configuration and scripting languages.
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
        -- Web / TypeScript
        "javascript", "jsdoc", "typescript", "tsx", "html", "css", "json", "jsonc",
        -- Backend / systems
        "go", "gomod", "gosum", "gowork", "rust", "python", "requirements", "sql",
        -- Config / tooling
        "bash", "dockerfile", "lua", "markdown", "markdown_inline", "yaml", "toml",
        "vim", "vimdoc", "regex", "diff", "gitcommit",
      })
    end,
  },
  {
    "mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        -- JavaScript / TypeScript
        "vtsls", "eslint-lsp", "prettierd",
        -- Go
        "gopls", "goimports",
        -- Rust
        "rust-analyzer",
        -- Python
        "pyright", "ruff",
        -- Other languages / config
        "lua-language-server", "json-lsp", "yaml-language-server",
        "css-lsp", "html-lsp", "bash-language-server",
        "dockerfile-language-server", "taplo",
        -- Formatters / shell tooling
        "stylua", "shfmt", "shellcheck",
      })
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft = vim.tbl_deep_extend("force", opts.formatters_by_ft, {
        -- First-class web formatting
        javascript = { "prettierd" },
        javascriptreact = { "prettierd" },
        typescript = { "prettierd" },
        typescriptreact = { "prettierd" },
        json = { "prettierd" },
        jsonc = { "prettierd" },
        css = { "prettierd" },
        html = { "prettierd" },
        markdown = { "prettierd" },
        yaml = { "prettierd" },
        -- Backend formatting
        go = { "goimports", "gofmt" },
        rust = { "rustfmt" },
        python = { "ruff_format" },
        -- Neovim / shell config
        lua = { "stylua" },
        sh = { "shfmt" },
        bash = { "shfmt" },
      })
    end,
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
