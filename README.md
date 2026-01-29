# Neovim config

This repo contains my Neovim configuration.

## Install on a new machine (Ubuntu)

```bash
git clone <your-repo-url> ~/.config/nvim
cd ~/.config/nvim
./bootstrap.sh
```

What the bootstrap does:
- Installs system dependencies (Neovim, ripgrep, fd, node, python, etc.).
- Runs `:Lazy sync` to install plugins.
- Installs common LSP servers (rust-analyzer, pyright).
- Installs Julia LanguageServer packages if Julia is available.

If you want extra LSPs, run `:Mason` in Neovim and install them there.

## Key shortcuts (leader = space)

- `Space + t`: Telescope live_grep
- `Space + e`: Toggle diagnostics for current line
- `Space + E`: Open diagnostics list (loclist)
- `Space + c`: Toggle autocompletion on/off
