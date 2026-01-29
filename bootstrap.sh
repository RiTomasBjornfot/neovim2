#!/usr/bin/env bash
set -euo pipefail

# Determine whether to use sudo.
if [[ "${EUID:-$(id -u)}" -ne 0 ]]; then
  SUDO="sudo"
else
  SUDO=""
fi

# Install system dependencies on Ubuntu/Debian.
if command -v apt-get >/dev/null 2>&1; then
  $SUDO apt-get update
  $SUDO apt-get install -y \
    git \
    neovim \
    ripgrep \
    fd-find \
    nodejs \
    npm \
    python3-pip \
    build-essential \
    unzip
else
  echo "Unsupported package manager. Install dependencies manually."
  exit 1
fi

# Ensure 'fd' is available on Ubuntu (package provides 'fdfind').
if ! command -v fd >/dev/null 2>&1 && command -v fdfind >/dev/null 2>&1; then
  mkdir -p "${HOME}/.local/bin"
  ln -sf "$(command -v fdfind)" "${HOME}/.local/bin/fd"
  echo "Linked fd -> fdfind in ${HOME}/.local/bin"
fi

# Install/update plugins via lazy.nvim.
if command -v nvim >/dev/null 2>&1; then
  nvim --headless "+Lazy! sync" +qa
else
  echo "nvim not found; install Neovim and re-run."
  exit 1
fi

# Install common LSP servers via Mason (non-blocking if Mason isn't ready yet).
if command -v nvim >/dev/null 2>&1; then
  nvim --headless "+MasonInstall rust-analyzer pyright bashls" +qa || true
fi

# Install Julia LanguageServer dependencies into the shared env (if Julia is installed).
if command -v julia >/dev/null 2>&1; then
  julia --project=@nvim-lspconfig -e 'using Pkg; Pkg.add(["LanguageServer","SymbolServer","StaticLint"]); Pkg.precompile()'
else
  echo "Julia not found; skip LanguageServer install."
fi

cat <<'EOF'
Bootstrap complete.
If you want extra LSPs, run :Mason in Neovim and install them there.
EOF
