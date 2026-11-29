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
| `prefix f` | live session or project picker (`fzf`), else session tree  |
| `prefix s` | list sessions (default)                                      |
| `prefix L` | switch to last session (default)                             |
| `prefix (` / `)` | previous / next session (default)                      |
| `prefix d` | detach (over SSH this also logs out)                         |
| `prefix ]` | paste buffer (current system clipboard, local only)          |
| `C-b C-b`  | send prefix to the inner (server) tmux                       |
| `F12`      | toggle passthrough to the inner tmux (nested over SSH)       |
| `C-h/j/k/l` | select pane left / down / up / right (no prefix)            |
| `M-h/j/k/l` | resize pane left / down / up / right (no prefix)            |
| `prefix S` | toggle input broadcast across panes (synchronize-panes)      |

### Sessionizer

| Command                 | Action                                              |
| ----------------------- | --------------------------------------------------- |
| `tmux-sessionizer`      | pick a live session or project dir (depth 2)        |
| `tmux-sessionizer <d>`  | create/switch to a session for `<d>`                |
| `TMUX_SESSIONIZER_DEPTH`| control picker search depth                         |

Session names follow paths: `~/api` → `api`, `~/work/api` → `work/api`, `~` →
`~`.

### Nested over SSH

Interactive SSH logins run `tmux-main`, which reuses a detached `main*` session
or creates one. If another client still holds `main`, you start in your own
session and can switch back to `main` with `prefix f`. Logging in from a local tmux creates a nested session.

- A client attached over SSH shows a red `SSH` label and active-pane border.
- `C-b C-b` sends the prefix inward; `F12` toggles passthrough (`OFF` shows
  while on).
- To paste the *local* clipboard into a remote pane, use alacritty's paste
  keybind (`Ctrl+Shift+V`); copy goes the other way over OSC 52.
- For a plain shell without tmux: `ssh -t host bash --norc`.

---

## keyd

Keyboard remapping daemon. Config: `_keyd/default.conf` → `/etc/keyd/default.conf`
(linked by hand; see `_docs/setup.md`).

| Key        | Action                                    |
| ---------- | ----------------------------------------- |
| `capslock` | `control` when held, `escape` when tapped |
| `esc`      | `capslock`                                |

Validate: `keyd check ~/dotfiles/_keyd/default.conf`. Reload after edits:
`sudo keyd reload`.
