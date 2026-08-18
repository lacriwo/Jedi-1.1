#!/usr/bin/env bash
# Read-only mount of the shared knowledge base for this Jedi-1.1 workspace.
# Looks at skills and files. Never commits or pushes to itagency-workspace.
set -euo pipefail

KB_REPO="${KB_REPO:-ITAtech-Pro/itagency-workspace}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
KB_DIR="${KB_DIR:-$ROOT/.kb/itagency-workspace}"
SKILLS_DEST="${SKILLS_DEST:-$HOME/.cursor/skills}"

mkdir -p "$(dirname "$KB_DIR")" "$SKILLS_DEST"

if ! command -v gh >/dev/null 2>&1; then
  echo "gh is not installed; cannot mount the knowledge base."
  exit 0
fi

if ! gh repo view "$KB_REPO" >/dev/null 2>&1; then
  echo "No GitHub read access to $KB_REPO."
  echo "This Cloud Agent token is scoped to Jedi-1.1 until the environment includes repositoryDependencies."
  echo "After access is granted, re-run: bash scripts/mount-kb-readonly.sh"
  exit 0
fi

if [ ! -d "$KB_DIR/.git" ]; then
  echo "==> Cloning $KB_REPO (read-only) into $KB_DIR"
  gh repo clone "$KB_REPO" "$KB_DIR"
else
  echo "==> Updating $KB_DIR"
  git -C "$KB_DIR" pull --ff-only
fi

# Block accidental pushes into the shared knowledge base.
git -C "$KB_DIR" remote set-url --push origin DISABLED-do-not-push-to-shared-knowledge-base

copied=0
copy_skill_tree() {
  local src="$1"
  local dest="$2"
  [ -d "$src" ] || return 0
  mkdir -p "$dest"
  while IFS= read -r -d '' skill_md; do
    local pkg rel
    pkg="$(dirname "$skill_md")"
    rel="${pkg#"$src"/}"
    mkdir -p "$dest/$rel"
    cp -R "$pkg/." "$dest/$rel/"
    echo "  skill $rel"
    copied=$((copied + 1))
  done < <(find "$src" -type f -name SKILL.md -print0)
}

echo "==> Copying skills into $SKILLS_DEST (local cache, not committed here)"
copy_skill_tree "$KB_DIR/.cursor/skills" "$SKILLS_DEST"
copy_skill_tree "$KB_DIR/.agents/skills" "$SKILLS_DEST"
copy_skill_tree "$KB_DIR/06 Toolkit/skills" "$SKILLS_DEST"
copy_skill_tree "$KB_DIR/06 Toolkit/cursor-skills" "$SKILLS_DEST"

echo "==> Knowledge base is readable at $KB_DIR"
echo "==> Skill packages copied: $copied"
echo "Do not git add .kb/ and do not push from that clone."
