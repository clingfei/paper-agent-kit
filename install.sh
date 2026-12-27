#!/usr/bin/env bash
set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

usage() {
  cat <<EOF
Usage: $(basename "$0") [OPTIONS] <target-paper-dir>

Symlink Paper Agent Kit files into <target-paper-dir> with the expected layout:
  AGENTS.md        -> $KIT_DIR/AGENTS.md
  CLAUDE.md        -> $KIT_DIR/CLAUDE.md
  docs             -> $KIT_DIR/docs
  .agents/skills   -> $KIT_DIR/.agents/skills   (.agents/ kept as a local dir)

Options:
  --claude         Also link .claude/skills -> ../.agents/skills for Claude Code
  --git-exclude    Add unignored kit paths to <target>/.git/info/exclude
  --gitignore      Add unignored kit paths to <target>/.gitignore
  --force          Back up conflicting existing files/dirs (*.bak.<timestamp>) and replace
  -n, --dry-run    Show planned actions without modifying <target-paper-dir>
  -h, --help       Show this help message
EOF
}

WITH_CLAUDE=0
GIT_MODE=""
FORCE=0
DRY_RUN=0
TARGET_DIR=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --claude)
      WITH_CLAUDE=1
      shift
      ;;
    --git-exclude)
      GIT_MODE="exclude"
      shift
      ;;
    --gitignore)
      GIT_MODE="gitignore"
      shift
      ;;
    --force)
      FORCE=1
      shift
      ;;
    -n|--dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      echo "Error: unknown option '$1'" >&2
      usage >&2
      exit 1
      ;;
    *)
      if [[ -n "$TARGET_DIR" ]]; then
        echo "Error: unexpected extra argument '$1'" >&2
        usage >&2
        exit 1
      fi
      TARGET_DIR="$1"
      shift
      ;;
  esac
done

if [[ -z "$TARGET_DIR" ]]; then
  usage >&2
  exit 1
fi

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Error: target directory '$TARGET_DIR' does not exist." >&2
  exit 1
fi

TARGET_DIR="$(cd "$TARGET_DIR" && pwd -P)"
if [[ "$TARGET_DIR" == "$KIT_DIR" ]]; then
  echo "Error: target directory cannot be paper-agent-kit itself ($KIT_DIR)." >&2
  exit 1
fi

TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
CONFLICTS=0

run_cmd() {
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "[dry-run] $*"
  else
    "$@"
  fi
}

is_identical_copy() {
  local src="$1"
  local dst="$2"
  if [[ -f "$src" && -f "$dst" && ! -L "$dst" ]]; then
    cmp -s "$src" "$dst"
    return $?
  fi
  if [[ -d "$src" && -d "$dst" && ! -L "$dst" ]]; then
    diff -rq "$src" "$dst" >/dev/null 2>&1
    return $?
  fi
  return 1
}

link_item() {
  local src="$1"
  local dst="$2"
  local label="${dst#"$TARGET_DIR"/}"
  local parent
  parent="$(dirname "$dst")"

  if [[ ! -d "$parent" ]]; then
    if [[ -e "$parent" || -L "$parent" ]]; then
      echo "[conflict] parent '$parent' exists and is not a directory" >&2
      CONFLICTS=$((CONFLICTS + 1))
      return
    fi
    run_cmd mkdir -p "$parent"
  fi

  if [[ -L "$dst" ]]; then
    local cur_target
    cur_target="$(readlink "$dst")"
    if [[ "$cur_target" == "$src" ]]; then
      echo "[ok]       $label -> $src (already linked)"
      return
    fi
    if [[ "$FORCE" -eq 1 ]]; then
      local bak="${dst}.bak.${TIMESTAMP}"
      echo "[backup]   $label (was symlink -> $cur_target) -> ${bak#"$TARGET_DIR"/}"
      run_cmd mv "$dst" "$bak"
    else
      echo "[conflict] $label points to '$cur_target' (expected '$src'); pass --force to replace" >&2
      CONFLICTS=$((CONFLICTS + 1))
      return
    fi
  elif [[ -e "$dst" ]]; then
    if is_identical_copy "$src" "$dst"; then
      echo "[upgrade]  $label matches kit copy; replacing with symlink"
      run_cmd rm -rf "$dst"
    elif [[ "$FORCE" -eq 1 ]]; then
      local bak="${dst}.bak.${TIMESTAMP}"
      echo "[backup]   $label -> ${bak#"$TARGET_DIR"/}"
      run_cmd mv "$dst" "$bak"
    else
      echo "[conflict] $label already exists and differs from kit; pass --force to back up and replace" >&2
      CONFLICTS=$((CONFLICTS + 1))
      return
    fi
  fi

  echo "[link]     $label -> $src"
  run_cmd ln -s "$src" "$dst"
}

link_item "$KIT_DIR/AGENTS.md" "$TARGET_DIR/AGENTS.md"
link_item "$KIT_DIR/CLAUDE.md" "$TARGET_DIR/CLAUDE.md"
link_item "$KIT_DIR/docs" "$TARGET_DIR/docs"
link_item "$KIT_DIR/.agents/skills" "$TARGET_DIR/.agents/skills"

if [[ "$WITH_CLAUDE" -eq 1 ]]; then
  link_item "../.agents/skills" "$TARGET_DIR/.claude/skills"
fi

if git -C "$TARGET_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  # Note: 'docs' has no trailing slash so Git matches both a symlink and a directory.
  IGNORE_CANDIDATES=("AGENTS.md" "CLAUDE.md" "docs" ".agents/")
  if [[ "$WITH_CLAUDE" -eq 1 ]]; then
    IGNORE_CANDIDATES+=(".claude/")
  fi

  UNIGNORED=()
  for entry in "${IGNORE_CANDIDATES[@]}"; do
    check_path="${entry%/}"
    if ! git -C "$TARGET_DIR" check-ignore -q "$check_path" 2>/dev/null; then
      UNIGNORED+=("$entry")
    fi
  done

  if [[ ${#UNIGNORED[@]} -gt 0 ]]; then
    if [[ "$GIT_MODE" == "exclude" ]]; then
      GIT_COMMON_DIR="$(git -C "$TARGET_DIR" rev-parse --git-common-dir)"
      if [[ "$GIT_COMMON_DIR" != /* ]]; then
        GIT_COMMON_DIR="$TARGET_DIR/$GIT_COMMON_DIR"
      fi
      EXCLUDE_FILE="$GIT_COMMON_DIR/info/exclude"
      if [[ "$DRY_RUN" -eq 1 ]]; then
        echo "[dry-run] append to $EXCLUDE_FILE: ${UNIGNORED[*]}"
      else
        mkdir -p "$(dirname "$EXCLUDE_FILE")"
        for entry in "${UNIGNORED[@]}"; do
          grep -qxF "$entry" "$EXCLUDE_FILE" 2>/dev/null || echo "$entry" >> "$EXCLUDE_FILE"
        done
        echo "[git]      added to ${EXCLUDE_FILE}: ${UNIGNORED[*]}"
      fi
    elif [[ "$GIT_MODE" == "gitignore" ]]; then
      GITIGNORE_FILE="$TARGET_DIR/.gitignore"
      if [[ "$DRY_RUN" -eq 1 ]]; then
        echo "[dry-run] append to $GITIGNORE_FILE: ${UNIGNORED[*]}"
      else
        for entry in "${UNIGNORED[@]}"; do
          grep -qxF "$entry" "$GITIGNORE_FILE" 2>/dev/null || echo "$entry" >> "$GITIGNORE_FILE"
        done
        echo "[git]      added to ${GITIGNORE_FILE}: ${UNIGNORED[*]}"
      fi
    else
      echo "[hint]     unignored in git: ${UNIGNORED[*]} (re-run with --git-exclude or --gitignore to ignore)"
    fi
  fi
fi

if [[ "$CONFLICTS" -gt 0 ]]; then
  echo "Finished with $CONFLICTS conflict(s). Re-run with --force to back up conflicting paths and link." >&2
  exit 1
fi
