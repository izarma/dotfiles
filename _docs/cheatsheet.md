# Cheatsheet

Lowercase means the key, uppercase means `Shift` + the key.

- **niri:** hold `Super` and press the key.
- **tmux:** press the **prefix**, then the key. The prefix is a `Caps Lock` tap (or `Ctrl+b`). Hold `Caps Lock` (~300 ms) to toggle real caps lock.

## Window and pane keys

| Key         | tmux                                 | niri                                     |
| ----------- | ------------------------------------ | ---------------------------------------- |
| `w a s d`   | focus pane                           | focus window / column                    |
| `A` / `D`   | —                                    | first / last column (also `Home` / `End`) |
| `q` / `e`   | previous / next window               | workspace up / down                      |
| `Tab`       | last window                          | previous workspace                       |
| `f` / `F`   | zoom pane / toggle status bar        | maximize column / fullscreen             |
| `r` / `R`   | type into all panes / reload config  | next / previous preset width             |
| `x` / `X`   | close pane (press twice) / detach    | close window / —                         |
| `t` / `T`   | split right / split below            | terminal (tmux `main`) / —               |
| `Return`    | —                                    | terminal without tmux                    |
| `v` / `V`   | window tree / popup shell            | overview / —                             |
| `g` / `G`   | [sessionizer](#sessionizer) / new window | app launcher / —                     |
| `Space`     | —                                    | empty workspace                          |
| `b` / `B`   | [copy mode](#copy-mode) / paste    | screenshot region (also `Print` alone) / — |
| `z`         | resize [mode](#modes)                | resize [mode](#modes)                    |
| `c`         | rearrange [mode](#modes)             | rearrange [mode](#modes)                 |
| `Grave`     | —                                    | system [mode](#system)                   |
| `Esc`       | —                                    | let the app use `Super` keys (on/off)    |
| `/`         | —                                    | show all shortcuts                       |

niri's recent-window switchers are on `Alt+Tab` and `Alt+Grave` (same app only).

## Modes

A mode lets you press several keys without holding `Super` or repeating the prefix. `z` starts resize and `c` starts rearrange; in niri, release `Super` before the next key.

- The same letter or `Esc` leaves, the other letter switches mode, and any unused key leaves without being typed.
- The niri bar or tmux status line shows the active mode.
- In niri, switch with the letter alone (`Super` + `z`/`c` stacks a second mode), and leave the mode before using the tmux prefix.

### Resize

| Key              | tmux                          | niri                          |
| ---------------- | ----------------------------- | ----------------------------- |
| `a` / `d`        | resize by 5 columns           | column width -10% / +10%      |
| `w` / `s`        | resize by 3 rows              | window height -10% / +10%     |
| `W A S D`        | bigger steps (15 columns / 10 rows) | 30% steps               |
| `e`              | spread panes evenly           | use the free width            |
| `r` / `R`        | next / previous layout        | preset window height (`r` only) |
| `f`              | zoom pane                     | maximize window to edges      |

### Rearrange

| Key       | tmux                                 | niri                                              |
| --------- | ------------------------------------ | ------------------------------------------------- |
| `w a s d` | swap pane                            | move window / column, past edges to the next workspace or monitor |
| `A` / `D` | move tmux window left / right        | move window into or out of a column, left / right |
| `q` / `e` | send pane to previous / next window  | move column to workspace up / down                |
| `Q` / `E` | pull pane from previous / next window | —                                                |
| `r`       | rotate panes                         | center column                                     |
| `b`       | move pane to its own window          | —                                                 |
| `n` / `m` | —                                    | move column to first / last                       |
| `g`       | —                                    | tabbed column                                     |
| `v`       | —                                    | toggle floating                                   |
| `f`       | —                                    | switch focus between floating and tiled           |
| `t`       | —                                    | center visible columns                            |

### System

niri only: `Super` + `Grave`, then one key. Times out after 4 s.

| Key | Action              | Key | Action                |
| --- | ------------------- | --- | --------------------- |
| `s` | settings            | `b` | screenshot screen     |
| `c` | control center      | `w` | screenshot window     |
| `t` | theme (wallpapers)  | `d` | display off           |
| `x` | lock screen         |     |                       |
| `q` | session menu        |     |                       |

## niri mouse

| Input                        | Action                                              |
| ---------------------------- | --------------------------------------------------- |
| `Super` + left-drag          | move window (right-click mid-drag floats)           |
| `Super` + right-drag         | resize window                                       |
| double-click left/right edge | expand column to full width                         |
| double-click top/bottom edge | reset window height                                 |
| `Super` + middle-drag        | sideways: scroll view / up-down: switch workspace   |
| `Super` + wheel              | workspace up / down                                 |
| `Super+Shift` + wheel        | focus column right / left                           |
| top-left corner              | overview                                            |
| drag a window in overview    | move it to another workspace                        |

Emergency quit: `Ctrl+Alt+Delete`.

---

## tmux

[Default tmux keys](https://man.openbsd.org/tmux.1#DEFAULT_KEY_BINDINGS) still work unless listed above. Also:

- `prefix y` / `prefix Y`: copy the visible pane / full scrollback
- `Alt` + wheel: previous / next window
- `Alt` + middle-click: pick something to paste

### Copy mode

Enter with `prefix b`. Search with `/` and `?`.

| Key       | Action              |
| --------- | ------------------- |
| `w a s d` | move                |
| `W A S D` | select              |
| `q` / `e` | half page up / down |
| `b`       | previous word       |
| `x`       | select line         |
| `v`       | start selection     |
| `c` / `y` | copy and exit       |
| `f`       | exit                |

### Sessionizer

`prefix g` picks a session or project folder. Folders are searched 2 levels deep (`TMUX_SESSIONIZER_DEPTH` changes this). `tmux-sessionizer <dir>` opens that folder's session directly. Session names follow paths: `~/work/api` → `work/api`.

### Over SSH

SSH logins open tmux in a `main` session, or a new one if `main` is in use (`prefix g` switches back).

- A red `SSH` label and pane border mark a remote session.
- Connecting from inside a local tmux nests the two. Press the prefix twice to send it to the inner one, or `F12` to send all keys inward (`OFF` shows while active). The remote needs this same tmux config.
- Paste your local clipboard with `Ctrl+Shift+V`.
- For a plain shell without tmux: `ssh -t host bash --norc`.

---

## kakoune

In normal mode `w a s d` replace `h j k l`, with `Shift` reversed: lowercase extends the selection, uppercase moves. `Space` collapses the selection to the cursor.

| Extend | Move | Replaced command is now on | Does                 |
| ------ | ---- | -------------------------- | -------------------- |
| `w`    | `W`  | `k`                        | next word            |
| `a`    | `A`  | `h`                        | append               |
| `s`    | `S`  | `j`                        | select regex matches |
| `d`    | `D`  | `l`                        | delete               |

- `Alt` follows the same swap: `Alt+l` deletes without copying, `Alt+h` selects the whole object.
- The goto (`g`) and view (`v`) menus also use `w a s d`, though they still list the default letters. Last buffer is `g h`; down one screen line is `g l`.
- Object keys are unchanged (`Alt+i` then `w` is still "word").

| Key / command  | Action                                      |
| -------------- | ------------------------------------------- |
| `#`            | toggle comment                              |
| `:find <name>` | open a file, with completion                |
| `:grep`        | search files                                |
| `:git <sub>`   | `blame` / `status` / `log`                  |
| `:new`         | open another window on the same session     |
| `:ide [name]`  | two panes: `main`, and `tools` for grep/make |

Git change markers and `.editorconfig` apply automatically when installed.
