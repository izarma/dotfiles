<h1>
  Dotfiles
  <a href="https://0rwx.com/"><img src="https://0rwx.com/static/AI-W-dark.svg" alt="0rwx" width="40" height="40" align="right"></a>
</h1>

Shared configuration for my Linux systems.

## Tooling

| Layer       | Tool            |
| ----------- | --------------- |
| Shell       | bash            |
| Multiplexer | tmux            |
| Editor      | kakoune         |
| Terminal    | alacritty       |
| Compositor  | niri + noctalia |
| Input       | keyd            |

## Documentation

- [Setup](_docs/setup.md)
- [Cheatsheet](_docs/cheatsheet.md)

## Dev notes

The niri mode bindings depend on keyd translating their input keys into F13–F24
chords; the XKB `fkeys:basic_13-24` option makes those keysyms available to niri.
After editing `_keyd/default.conf`, validate and reload it with:

```sh
keyd check ~/dotfiles/_keyd/default.conf
sudo keyd reload
```

The tmux config enables OSC 52 clipboard forwarding; use tmux's
`set-clipboard external` option on untrusted hosts. Kakoune uses `wl-copy` and
`wl-paste` on Wayland, otherwise it writes through tmux or directly to a TTY via
OSC 52. If a bad keyd config leaves the keyboard unusable,
`backspace+escape+enter` kills keyd.
