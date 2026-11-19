# Rex

[Rex](https://www.superlogical.com/rex) — context-aware terminal command center from Superlogical.

Installing

1. Install Rex:
```shell
brew install --cask superlogical/tap/rex
```

2. Stow the config:
```shell
stow rex --adopt
git restore rex
```

## Fonts

Rex does not use `JetBrainsMono Nerd Font Mono` by default, so icon glyphs look wrong until
you set the terminal font manually in **Settings > Terminal > Typography**:

- Font: `JetBrainsMono Nerd Font Mono`
- Size: `18`

These are stored in `UserDefaults` (`defaults read com.superlogical.rex`, keys
`Workspace.terminalFontName` / `Workspace.terminalFontPointSize`), not in `init.lua`, so
they cannot be stowed with the rest of this directory.