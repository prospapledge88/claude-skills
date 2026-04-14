#!/usr/bin/env bash
set -euo pipefail

# Claude Skills Sync — copies canonical skills from this repo into target project repos
# Usage: ./sync.sh [--dry-run] [--skill SKILL_PATH] [--repo REPO_NAME]

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MANIFEST="$SCRIPT_DIR/manifest.json"
SKILLS_DIR="$SCRIPT_DIR/skills"

DRY_RUN=false
FILTER_SKILL=""
FILTER_REPO=""

while [[ $# -gt 0 ]]; do
  case $1 in
    --dry-run)  DRY_RUN=true; shift ;;
    --skill)    FILTER_SKILL="$2"; shift 2 ;;
    --repo)     FILTER_REPO="$2"; shift 2 ;;
    -h|--help)
      echo "Usage: ./sync.sh [--dry-run] [--skill SKILL_PATH] [--repo REPO_NAME]"
      echo ""
      echo "  --dry-run   Show what would change without copying"
      echo "  --skill     Only sync a specific skill (e.g. research/content-research-writer)"
      echo "  --repo      Only sync to a specific repo (e.g. prospapledge88/brand-researcher)"
      exit 0
      ;;
    *) echo "Unknown option: $1"; exit 1 ;;
  esac
done

if ! command -v jq &>/dev/null; then
  echo "Error: jq is required. Install with: brew install jq"
  exit 1
fi

TOTAL_SYNCED=0
TOTAL_SKIPPED=0
TOTAL_CHANGED=0
REPOS_WITH_CHANGES=()

echo "=== Claude Skills Sync ==="
echo "Source: $SKILLS_DIR"
echo "Manifest: $MANIFEST"
$DRY_RUN && echo "Mode: DRY RUN"
echo ""

# Iterate over each skill in the manifest
for SKILL_KEY in $(jq -r '.skills | keys[]' "$MANIFEST"); do
  # Apply skill filter
  if [[ -n "$FILTER_SKILL" && "$SKILL_KEY" != "$FILTER_SKILL" ]]; then
    continue
  fi

  SKILL_SRC="$SKILLS_DIR/$SKILL_KEY"
  TARGET_PATH=$(jq -r ".skills[\"$SKILL_KEY\"].target_path" "$MANIFEST")
  TARGETS=$(jq -r ".skills[\"$SKILL_KEY\"].targets[]" "$MANIFEST" 2>/dev/null || true)

  if [[ -z "$TARGETS" ]]; then
    ((TOTAL_SKIPPED++)) || true
    continue
  fi

  for TARGET_REPO in $TARGETS; do
    # Apply repo filter
    if [[ -n "$FILTER_REPO" && "$TARGET_REPO" != "$FILTER_REPO" ]]; then
      continue
    fi

    LOCAL_PATH=$(jq -r ".projects[\"$TARGET_REPO\"].local_path" "$MANIFEST")
    DEST="$LOCAL_PATH/$TARGET_PATH"

    if [[ ! -d "$LOCAL_PATH" ]]; then
      echo "  SKIP $TARGET_REPO — local path not found: $LOCAL_PATH"
      ((TOTAL_SKIPPED++)) || true
      continue
    fi

    # Check if there are actual differences
    if [[ -d "$DEST" ]]; then
      DIFF_OUTPUT=$(diff -rq "$SKILL_SRC" "$DEST" 2>/dev/null || true)
      if [[ -z "$DIFF_OUTPUT" ]]; then
        # No changes needed
        ((TOTAL_SKIPPED++)) || true
        continue
      fi
    fi

    # There are changes (or dest doesn't exist yet)
    echo "[$SKILL_KEY] → $TARGET_REPO"

    if [[ -d "$DEST" ]]; then
      # Show what changed
      diff -rq "$SKILL_SRC" "$DEST" 2>/dev/null | while read -r line; do
        echo "  $line"
      done || true
    else
      echo "  NEW — skill does not exist in target yet"
    fi

    if $DRY_RUN; then
      echo "  (dry run — no changes made)"
    else
      mkdir -p "$DEST"
      rsync -a --delete "$SKILL_SRC/" "$DEST/"
      echo "  SYNCED"
    fi

    ((TOTAL_CHANGED++)) || true

    # Track repos with changes for summary
    if [[ ! " ${REPOS_WITH_CHANGES[*]:-} " =~ " $TARGET_REPO " ]]; then
      REPOS_WITH_CHANGES+=("$TARGET_REPO")
    fi

    ((TOTAL_SYNCED++)) || true
  done
done

echo ""
echo "=== Summary ==="
echo "Skills synced: $TOTAL_SYNCED"
echo "Skills unchanged: $TOTAL_SKIPPED"
echo "Changes made: $TOTAL_CHANGED"

if [[ ${#REPOS_WITH_CHANGES[@]} -gt 0 ]]; then
  echo ""
  echo "Repos with changes:"
  for repo in "${REPOS_WITH_CHANGES[@]}"; do
    local_path=$(jq -r ".projects[\"$repo\"].local_path" "$MANIFEST")
    echo "  $repo ($local_path)"
  done
  echo ""
  if ! $DRY_RUN; then
    echo "Next steps:"
    echo "  1. Review changes in each repo: cd <repo> && git diff"
    echo "  2. Commit: git add .claude/skills/ && git commit -m 'chore: sync shared skills from claude-skills'"
    echo "  3. Push: git push"
  fi
fi
