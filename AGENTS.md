# Instructions for AI coding agents (Claude Code, Codex, Cursor, others)

This repository is a terminal color theme called "Ressurgência das Cinzas" plus the Fira Code font.

## When the user asks you to install this theme

1. Run, from the user's machine:
   `curl -fsSL https://raw.githubusercontent.com/Hackerdomarketing/ressurgencia-das-cinzas-terminal-theme/main/install.sh | bash`
   If this repository is already cloned, run `bash install.sh` from its root instead.
2. The installer copies Fira Code into the user font folder, imports the profile into macOS Terminal and makes it the default,
   activates the theme in Ghostty and cmux (cmux reads the Ghostty config; the old config is backed up), imports colors into iTerm2,
   and copies the Warp theme to ~/.warp/themes when Warp or Orca exists.
   In Orca the user still clicks Settings > Terminal > Import from Warp once; tell them that.
   It also installs and turns on the Claude Code theme (~/.claude/themes, "theme": "custom:ressurgencia-das-cinzas" in settings.json)
   and the Codex syntax theme (~/.codex/themes, [tui] theme = "ressurgencia-das-cinzas" in config.toml), backing up each config first.
   Claude Code and Codex must be restarted to show the new theme.
3. Add `--keep-default` if the user wants the macOS Terminal profile imported without becoming the default.
4. For the VS Code integrated terminal, merge `themes/vscode/settings-snippet.json` into the user's `settings.json` only if they ask.
5. Tell the user to open a new terminal window. In Ghostty or cmux, reopen the app or reload the config.

## Files

- `themes/terminal-app/` macOS Terminal profile
- `themes/ghostty/` Ghostty and cmux theme
- `themes/iterm2/` iTerm2 color preset
- `themes/warp/` Warp and Orca theme
- `themes/vscode/` VS Code terminal colors
- `themes/claude-code/` Claude Code theme (user messages on brick red, Claude in gold, diff bands)
- `themes/codex/` Codex syntax and markdown theme (.tmTheme)
- `fonts/FiraCode/` Fira Code font files and their SIL Open Font License
