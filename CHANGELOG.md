# ChangeLog

## 2026-11-10
### Fixed
  - nvim `<c-hjkl>` never handed off to herdr panes: lazy.nvim installs `keys` maps before sourcing vim-tmux-navigator, whose default maps then overwrote them; set `g:tmux_navigator_no_mappings` in `init`
  - nvim `<c-\>` mapping: drop stray `<C-U>` inside `<cmd>`

## 2026-11-05
### Added
  - herdr stow package (`herdr/`) - `config.toml` + `navigate.sh`, stowed file-by-file since `~/.config/herdr` also holds runtime state
  - vim-aware `ctrl+h/j/k/l` pane navigation in herdr (vim-tmux-navigator equivalent)
     - herdr: `ctrl+hjkl` runs `navigate.sh`, which forwards the key to (n)vim/fzf or focuses the neighboring herdr pane
     - nvim: at a split edge, `<c-hjkl>` hands off via `herdr pane focus`; outside herdr it falls back to vim-tmux-navigator
     - tradeoff: in a plain shell, `ctrl+hjkl` no longer reach the shell (backspace, newline, kill-line, clear-screen)

## 2024-04-07
### Added
  - new nvim plugins - which-key / lazygit.nvim
     - ref: [How I Setup Neovim On My Mac To Make it AMAZING in 2024](https://www.josean.com/posts/how-to-setup-neovim-2024)
