#!/bin/bash
set -e

# Learn Skill — installer
# Kopiuje skill /learn + /learn-review do projektu Claude Code
# Użycie: ./install.sh [ścieżka-do-projektu] [--force]

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="${1:-.}"
FORCE=false

# Parse flags
for arg in "$@"; do
  case "$arg" in
    --force) FORCE=true ;;
  esac
done

# Resolve target to absolute path
TARGET="$(cd "$TARGET" 2>/dev/null && pwd)" || { echo "❌ Katalog '$1' nie istnieje"; exit 1; }

echo "Learn Skill — Installer"
echo "========================"
echo "Target: $TARGET"
echo ""

# --- Prereq check ---
echo "Sprawdzam wymagania..."

if ! command -v python3 &>/dev/null; then
  echo "❌ Python 3 nie znaleziony. Zainstaluj: https://python.org"
  exit 1
fi
echo "  ✓ Python 3"

if command -v yt-dlp &>/dev/null; then
  echo "  ✓ yt-dlp"
else
  echo "  ⚠ yt-dlp nie znaleziony — zainstaluj: brew install yt-dlp"
fi

if command -v notebooklm &>/dev/null; then
  echo "  ✓ notebooklm CLI"
else
  echo "  ⚠ notebooklm CLI nie znaleziony — zainstaluj: pipx install 'notebooklm-py[browser]'"
fi

echo ""

# --- Check existing installation ---
SKILL_DIR="$TARGET/.claude/skills/learn"
REVIEW_DIR="$TARGET/.claude/skills/learn-review"

if [[ -d "$SKILL_DIR" ]] || [[ -d "$REVIEW_DIR" ]]; then
  if [[ "$FORCE" != true ]]; then
    echo "⚠ Skill już zainstalowany w $TARGET"
    echo "  Użyj --force żeby nadpisać: ./install.sh $TARGET --force"
    exit 1
  else
    echo "→ Nadpisuję istniejącą instalację (--force)"
  fi
fi

# --- Copy files ---
echo "Kopiuję pliki..."

mkdir -p "$TARGET/.claude/skills/learn/scripts"
mkdir -p "$TARGET/.claude/skills/learn/references"
mkdir -p "$TARGET/.claude/skills/learn-review"
mkdir -p "$TARGET/.claude/commands"

cp "$SCRIPT_DIR/learn/SKILL.md" "$TARGET/.claude/skills/learn/"
cp "$SCRIPT_DIR/learn/scripts/youtube_search.py" "$TARGET/.claude/skills/learn/scripts/"
cp "$SCRIPT_DIR/learn/references/"*.md "$TARGET/.claude/skills/learn/references/"
cp "$SCRIPT_DIR/learn-review/SKILL.md" "$TARGET/.claude/skills/learn-review/"
cp "$SCRIPT_DIR/commands/learn.md" "$TARGET/.claude/commands/"
cp "$SCRIPT_DIR/commands/learn-review.md" "$TARGET/.claude/commands/"

echo "  ✓ learn/SKILL.md"
echo "  ✓ learn/scripts/youtube_search.py"
echo "  ✓ learn/references/ (4 pliki)"
echo "  ✓ learn-review/SKILL.md"
echo "  ✓ commands/learn.md"
echo "  ✓ commands/learn-review.md"

# --- .gitignore ---
if [[ -d "$TARGET/.git" ]]; then
  GITIGNORE="$TARGET/.gitignore"
  if [[ -f "$GITIGNORE" ]]; then
    if ! grep -q "learn-output" "$GITIGNORE" 2>/dev/null; then
      echo "" >> "$GITIGNORE"
      echo "# Learn skill output" >> "$GITIGNORE"
      echo "learn-output/" >> "$GITIGNORE"
      echo "  ✓ Dodano learn-output/ do .gitignore"
    fi
  else
    echo "# Learn skill output" > "$GITIGNORE"
    echo "learn-output/" >> "$GITIGNORE"
    echo "  ✓ Stworzono .gitignore z learn-output/"
  fi
fi

# --- Done ---
echo ""
echo "✅ Skill /learn zainstalowany!"
echo ""
echo "Następne kroki:"
echo "  1. brew install yt-dlp                        (jeśli nie masz)"
echo "  2. pipx install 'notebooklm-py[browser]'      (jeśli nie masz)"
echo "  3. notebooklm login                            (jednorazowa autoryzacja Google)"
echo "  4. W Claude Code: /learn [temat do nauki]"
echo ""
echo "Pliki wyjściowe trafią do: ./learn-output/"
echo "Konfiguracja: ustaw LEARN_OUTPUT_DIR żeby zmienić katalog."
