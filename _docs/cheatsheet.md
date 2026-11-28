# Cheatsheet

## `dots` helper

Manage stow packages from `~/dotfiles`. Run `~/dotfiles/dots` or symlink it into
`~/.local/bin`.

| Command             | What it does                                              |
| ------------------- | --------------------------------------------------------- |
| `dots add <name>`   | Move `~/.config/<name>` into the repo and stow it         |
| `dots drop <name>`  | Unstow packages (repo copies stay untouched)              |
| `dots sync [name]`  | Restow all (or named) packages, pruning obsolete links    |
| `dots list`         | Show packages, layout kind and stow status                |

---

## tmux

Prefix is the default `C-b` (kept explicit for the nested-SSH workflow).

### Bindings

| Key        | Action                                                       |
| ---------- | ------------------------------------------------------------ |
| `prefix r` | reload `~/.config/tmux/tmux.conf`                            |
| `prefix f` | project picker via `fzf` (`tmux-sessionizer`), else session tree |
| `prefix s` | list sessions (default)                                      |
| `prefix L` | switch to last session (default)                             |
| `C-b C-b`  | send prefix to the inner (server) tmux                       |
| `F12`      | toggle passthrough to the inner tmux (nested over SSH)       |

### Sessionizer

| Command                 | Action                                              |
| ----------------------- | --------------------------------------------------- |
| `tmux-sessionizer`      | pick a project dir with `fzf` (depth 2 by default)  |
| `tmux-sessionizer <d>`  | create/switch to a session for `<d>`                |
| `TMUX_SESSIONIZER_DEPTH`| control picker search depth                         |

Session names follow paths: `~/api` → `api`, `~/work/api` → `work/api`, `~` →
`~`.

### Nested over SSH

Interactive SSH logins auto-attach to the server's first `main` session. Since
SSH does not forward `$TMUX`, the server cannot detect that your client is
already in tmux, so each login creates a nested session.

- A tmux started over SSH shows a red `SSH` status bar and a red active-pane
  border.
- `C-b C-b` sends the prefix inward; `F12` toggles passthrough.
- For a plain shell without tmux: `ssh -t host bash --norc`.
