#!/usr/bin/env bash
# Ressurgência das Cinzas — installer
# Installs the Fira Code font and the theme for every supported terminal found on this computer.
#
#   curl -fsSL https://raw.githubusercontent.com/Hackerdomarketing/ressurgencia-das-cinzas-terminal-theme/main/install.sh | bash
#
# Options:
#   --keep-default   import the theme into macOS Terminal but do not make it the default profile
#   --no-font        skip the Fira Code font
set -euo pipefail

REPOSITORY="Hackerdomarketing/ressurgencia-das-cinzas-terminal-theme"
TERMINAL_PROFILE="Ressurgencia-das-Cinzas"
GHOSTTY_THEME="ressurgencia-das-cinzas"
MAKE_DEFAULT=1
INSTALL_FONT=1

for argument in "$@"; do
  case "$argument" in
    --keep-default) MAKE_DEFAULT=0 ;;
    --no-font) INSTALL_FONT=0 ;;
    *) echo "Unknown option: $argument" >&2; exit 1 ;;
  esac
done

say() { printf '  %s\n' "$*"; }
done_step() { printf '  \033[38;2;255;106;0m✓\033[0m %s\n' "$*"; }

# Find the theme files: next to this script, or download them when run through curl.
SCRIPT_DIRECTORY=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIRECTORY="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi
if [ -n "$SCRIPT_DIRECTORY" ] && [ -d "$SCRIPT_DIRECTORY/themes" ]; then
  SOURCE="$SCRIPT_DIRECTORY"
else
  DOWNLOAD_DIRECTORY="$(mktemp -d)"
  trap 'rm -rf "$DOWNLOAD_DIRECTORY"' EXIT
  say "Downloading the theme from github.com/$REPOSITORY ..."
  curl -fsSL "https://github.com/$REPOSITORY/archive/refs/heads/main.tar.gz" | tar -xz -C "$DOWNLOAD_DIRECTORY"
  SOURCE="$(find "$DOWNLOAD_DIRECTORY" -mindepth 1 -maxdepth 1 -type d | head -1)"
fi

echo ""
echo "  Ressurgência das Cinzas"
echo ""

# 1. Font
if [ "$INSTALL_FONT" -eq 1 ]; then
  if [ "$(uname)" = "Darwin" ]; then FONT_DIRECTORY="$HOME/Library/Fonts"; else FONT_DIRECTORY="${XDG_DATA_HOME:-$HOME/.local/share}/fonts"; fi
  mkdir -p "$FONT_DIRECTORY"
  cp "$SOURCE/fonts/FiraCode/"*.ttf "$FONT_DIRECTORY/"
  command -v fc-cache >/dev/null 2>&1 && [ "$(uname)" != "Darwin" ] && fc-cache -f "$FONT_DIRECTORY" >/dev/null 2>&1 || true
  done_step "Fira Code font installed in $FONT_DIRECTORY"
fi

# 2. macOS Terminal
if [ "$(uname)" = "Darwin" ]; then
  profile_exists() { [ "$(osascript -e "tell application \"Terminal\" to exists settings set \"$TERMINAL_PROFILE\"" 2>/dev/null)" = "true" ]; }
  if ! profile_exists; then
    open "$SOURCE/themes/terminal-app/$TERMINAL_PROFILE.terminal"
    for _ in $(seq 1 30); do sleep 0.5; profile_exists && break; done
  fi
  if profile_exists; then
    if [ "$MAKE_DEFAULT" -eq 1 ]; then
      osascript >/dev/null <<APPLESCRIPT
tell application "Terminal"
  set themeProfile to settings set "$TERMINAL_PROFILE"
  set default settings to themeProfile
  set startup settings to themeProfile
  repeat with terminalWindow in windows
    repeat with terminalTab in tabs of terminalWindow
      set current settings of terminalTab to themeProfile
    end repeat
  end repeat
end tell
APPLESCRIPT
      done_step "macOS Terminal: theme imported and set as default"
    else
      done_step "macOS Terminal: theme imported (Settings > Profiles > $TERMINAL_PROFILE)"
    fi
  else
    say "macOS Terminal: could not confirm the import. Double-click themes/terminal-app/$TERMINAL_PROFILE.terminal"
  fi
fi

# 3. Ghostty and cmux (cmux reads the Ghostty config)
GHOSTTY_CONFIG_DIRECTORY="${XDG_CONFIG_HOME:-$HOME/.config}/ghostty"
if [ -d "$GHOSTTY_CONFIG_DIRECTORY" ] || [ -d "/Applications/Ghostty.app" ] || [ -d "/Applications/cmux.app" ] || command -v ghostty >/dev/null 2>&1; then
  mkdir -p "$GHOSTTY_CONFIG_DIRECTORY/themes"
  cp "$SOURCE/themes/ghostty/$GHOSTTY_THEME" "$GHOSTTY_CONFIG_DIRECTORY/themes/"
  GHOSTTY_CONFIG="$GHOSTTY_CONFIG_DIRECTORY/config"
  [ -f "$GHOSTTY_CONFIG" ] || touch "$GHOSTTY_CONFIG"
  if grep -qE "^[[:space:]]*theme[[:space:]]*=[[:space:]]*$GHOSTTY_THEME[[:space:]]*$" "$GHOSTTY_CONFIG"; then
    done_step "Ghostty / cmux: theme already active"
  else
    cp "$GHOSTTY_CONFIG" "$GHOSTTY_CONFIG.backup-before-ressurgencia-$(date +%Y%m%d-%H%M%S)"
    if grep -qE '^[[:space:]]*theme[[:space:]]*=' "$GHOSTTY_CONFIG"; then
      sed -i.tmp -E "s|^[[:space:]]*theme[[:space:]]*=.*|theme = $GHOSTTY_THEME|" "$GHOSTTY_CONFIG" && rm -f "$GHOSTTY_CONFIG.tmp"
    else
      printf '\ntheme = %s\n' "$GHOSTTY_THEME" >> "$GHOSTTY_CONFIG"
    fi
    done_step "Ghostty / cmux: theme active (old config backed up next to it). Reopen the app or reload its config"
  fi
fi

# 4. iTerm2
if [ -d "/Applications/iTerm.app" ]; then
  open -a iTerm "$SOURCE/themes/iterm2/$TERMINAL_PROFILE.itermcolors" || true
  done_step "iTerm2: colors imported. Pick them in Settings > Profiles > Colors > Color Presets"
fi

# 5. Warp and Orca (Orca imports themes from the Warp themes folder)
if [ -d "$HOME/.warp" ] || [ -d "/Applications/Warp.app" ] || [ -d "/Applications/Orca.app" ]; then
  mkdir -p "$HOME/.warp/themes"
  cp "$SOURCE/themes/warp/$GHOSTTY_THEME.yaml" "$HOME/.warp/themes/"
  { [ -d "$HOME/.warp" ] && [ -d "/Applications/Warp.app" ]; } && done_step "Warp: theme copied. Pick it in Settings > Appearance > Themes"
  [ -d "/Applications/Orca.app" ] && done_step "Orca: theme ready. In Orca open Settings > Terminal > Import from Warp and import it"
fi

# 6. Claude Code (colors for your messages, Claude's replies and diffs)
CLAUDE_DIRECTORY="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
if [ -d "$CLAUDE_DIRECTORY" ] || command -v claude >/dev/null 2>&1; then
  mkdir -p "$CLAUDE_DIRECTORY/themes"
  cp "$SOURCE/themes/claude-code/$GHOSTTY_THEME.json" "$CLAUDE_DIRECTORY/themes/"
  CLAUDE_SETTINGS="$CLAUDE_DIRECTORY/settings.json"
  RESULT=0
  python3 - "$CLAUDE_SETTINGS" "$GHOSTTY_THEME" <<'PYTHON' 2>/dev/null || RESULT=$?
import json, os, shutil, sys, time
path, theme = sys.argv[1], "custom:" + sys.argv[2]
data = {}
if os.path.exists(path):
    with open(path) as handle:
        data = json.load(handle)
    if data.get("theme") == theme:
        sys.exit(3)
    shutil.copy(path, path + ".backup-before-ressurgencia-" + time.strftime("%Y%m%d-%H%M%S"))
data["theme"] = theme
with open(path, "w") as handle:
    json.dump(data, handle, indent=2, ensure_ascii=False)
    handle.write("\n")
PYTHON
  case "$RESULT" in
    0) done_step "Claude Code: theme active (settings backed up). Restart Claude Code to see it" ;;
    3) done_step "Claude Code: theme already active" ;;
    *) done_step "Claude Code: theme copied. Type /theme in Claude Code and pick Ressurgência das Cinzas" ;;
  esac
fi

# 7. Codex (syntax and markdown colors, so it stops using pink and teal)
CODEX_DIRECTORY="${CODEX_HOME:-$HOME/.codex}"
if [ -d "$CODEX_DIRECTORY" ] || command -v codex >/dev/null 2>&1; then
  mkdir -p "$CODEX_DIRECTORY/themes"
  cp "$SOURCE/themes/codex/$GHOSTTY_THEME.tmTheme" "$CODEX_DIRECTORY/themes/"
  CODEX_CONFIG="$CODEX_DIRECTORY/config.toml"
  RESULT=0
  python3 - "$CODEX_CONFIG" "$GHOSTTY_THEME" <<'PYTHON' 2>/dev/null || RESULT=$?
import os, re, shutil, sys, time
path, theme = sys.argv[1], sys.argv[2]
text = open(path).read() if os.path.exists(path) else ""
lines = text.splitlines()
section = None
tui_header = None
theme_line = None
for index, line in enumerate(lines):
    header = re.match(r"\s*\[([^\]]+)\]\s*$", line)
    if header:
        section = header.group(1).strip()
        if section == "tui":
            tui_header = index
        continue
    if section == "tui" and re.match(r"\s*theme\s*=", line):
        theme_line = index
wanted = 'theme = "%s"' % theme
if theme_line is not None and lines[theme_line].strip() == wanted:
    sys.exit(3)
if text:
    shutil.copy(path, path + ".backup-before-ressurgencia-" + time.strftime("%Y%m%d-%H%M%S"))
if theme_line is not None:
    lines[theme_line] = wanted
elif tui_header is not None:
    lines.insert(tui_header + 1, wanted)
else:
    first_table = next((i for i, l in enumerate(lines) if re.match(r"\s*\[", l)), len(lines))
    lines[first_table:first_table] = ["[tui]", wanted, ""]
open(path, "w").write("\n".join(lines) + "\n")
PYTHON
  case "$RESULT" in
    0) done_step "Codex: theme active (config backed up). Restart Codex to see it" ;;
    3) done_step "Codex: theme already active" ;;
    *) done_step "Codex: theme copied. Type /theme in Codex and pick ressurgencia-das-cinzas" ;;
  esac
fi

echo ""
echo "  Done. Open a new terminal window to see it."
echo "  VS Code terminal: paste themes/vscode/settings-snippet.json into your settings.json"
echo ""
