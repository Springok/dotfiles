# ChangeLog

## 2026-12-10
### Added
  - rex stow package (`rex/`) - `init.lua` migrated from tmux + herdr (+ iTerm2 globals), stowed file-by-file like herdr; added to `install/mac_os.zsh`
     - prefix `` ` ``; herdr wins where it overlaps tmux; `` `>r `` enters a resize repeat mode

## 2026-12-02
### Added
  - herdr workspace / agent shortcuts (tmux-flavoured)
     - workspaces: `prefix+f` goto picker, `prefix+C` new, `prefix+(`/`)` prev/next, `prefix+shift+1..9` switch
     - agents: `prefix+a`/`A` next/prev, `ctrl+alt+1..9` focus agent row
     - `prefix+;` last pane, `prefix+L` lazygit popup
### Fixed
  - herdr was running a near-default, unlinked `~/.config/herdr/config.toml` (stow symlink had been replaced); re-stowed `herdr/` and added it to `install/mac_os.zsh` (pre-creates `~/.config/herdr` so stow links file-by-file)

## 2026-11-10
### Fixed
  - container zsh asked for ssh key passphrases on every herdr start: restored panes raced the OrbStack agent socket, so the zim `ssh` module spawned an empty `ssh-agent` per pane and ran `ssh-add`
     - drop `zmodule ssh` from `zsh-docker-env/.zimrc`
     - `zsh-docker-env/.zshenv` pins `SSH_AUTH_SOCK` to the forwarded macOS agent (`/run/host-services/ssh-auth.sock`)
     - `ssh-add` of passphrase-less keys: fix `2&>` (passed a stray `2` arg) and close stdin so it never prompts
  - mac host: same no-prompt shell startup; passphrase keys load on first use instead
     - drop `zmodule ssh` from `zsh-mac-host/.zimrc`; same `2&>` fix in `.zshrc`
     - `~/.ssh/config` (not in this repo, shared with the container via OrbStack mount): `AddKeysToAgent yes`, so the first ssh after a reboot asks once and caches the key in the Mac agent; no macOS Keychain (`UseKeychain` also breaks Linux ssh on the shared file)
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
