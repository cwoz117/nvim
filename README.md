# nvim

Neovim 0.12+ config (lazy.nvim).

## Requirements

- `tree-sitter` CLI >= 0.26.1 and a C compiler, for nvim-treesitter's `main` branch.
  Install the CLI with cargo, **not npm**: `cargo install tree-sitter-cli --locked`
  (the prebuilt GitHub binary needs a newer glibc than Ubuntu 22.04 has).
- `curl` and `tar`.
- On WSL: `wsl-copy` / `wsl-paste` on PATH (clipboard bridge in `init.lua`).

## Notes

- nvim-treesitter is on `main`. The old `master` branch is frozen and breaks on
  Neovim 0.12+ with `attempt to call method 'range' (a nil value)` when a
  markdown file has a fenced code block. Parsers are installed at startup;
  highlighting and indent are enabled in the `FileType` autocmd in
  `lua/plugins/plugins.lua`.
- After a plugin update that touches nvim-treesitter, run `:TSUpdate`.
