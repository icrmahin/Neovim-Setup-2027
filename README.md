# Neovim product-engineering setup

A LazyVim-based Neovim configuration for a TypeScript-first product engineering workflow.

## Primary stack

- TypeScript, React, React Native and Expo
- Node.js, Hono and tRPC
- PostgreSQL, Drizzle and Zod
- Lua for Neovim configuration

## Included workflow

- LSP: TypeScript, ESLint, Lua, JSON, YAML, CSS, HTML, Bash, Dockerfile and TOML
- Treesitter parsers for the languages and formats above
- Mason-managed language servers, formatters and shell utilities
- Conform formatting with Prettier, Stylua and shfmt
- LazyVim diagnostics, code actions, completion, snippets, Git signs and picker workflows
- Trouble diagnostics, project/recent-file navigation, terminal and Lazygit shortcuts
- Existing Omarchy theme integration, transparency and remote clipboard behavior preserved

## Custom keymaps

| Key | Action |
| --- | --- |
| `<leader>cf` | Format file or selection |
| `<leader>cd` | Show line diagnostics |
| `<leader>cD` | Send diagnostics to location list |
| `[d` / ` ]d` | Previous / next diagnostic |
| `<leader>gg` | Lazygit |
| `<leader>gB` | Browse current Git remote |
| `<leader>fp` | Project picker |
| `<leader>fR` | Recent files |
| `<leader>ft` | Terminal |
| `<Shift-h>` / `<Shift-l>` | Previous / next buffer |
| `<leader>bd` | Delete buffer |

Formatting remains manual by default, matching the existing configuration.

## First launch

1. Ensure `node`, `npm`, `git` and a C compiler are available.
2. Start Neovim and run `:Lazy sync`.
3. Run `:Mason` and confirm the configured servers and tools install.
4. Run `:checkhealth` and resolve any environment-specific warnings.
5. Open a TypeScript project and verify `:LspInfo`, completion, diagnostics and `<leader>cf`.

This configuration is designed as an additive layer over Omarchy. Omarchy-managed theme symlinks and theme files must remain intact.
