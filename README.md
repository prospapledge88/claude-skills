# claude-skills

Central source of truth for shared Claude Code skills used across multiple repositories.

## How it works

1. **This repo** holds the canonical version of every shared skill
2. **`manifest.json`** maps each skill to the repos that use it
3. **`sync.sh`** copies skills from here into target repos locally
4. **`archon-skill-sync`** workflow automates this with PRs for each repo

## Structure

```
skills/
├── infrastructure/    # Core tooling (archon)
├── research/          # Research & analysis skills
├── content/           # Content creation & transformation
├── strategy/          # Business strategy & decision-making
├── quality/           # QA, evaluation, and meta-skills
└── ux/                # UX research & documentation
```

## Usage

### Manual sync (local)

```bash
# Sync all skills to all repos
./sync.sh

# Sync a specific skill
./sync.sh --skill research/content-research-writer

# Sync to a specific repo only
./sync.sh --repo prospapledge88/brand-researcher

# Dry run (show what would change)
./sync.sh --dry-run
```

### Via Archon

```
archon-skill-sync  (syncs all, creates PRs for each repo with changes)
```

## Adding a skill

1. Add the skill directory under the appropriate category in `skills/`
2. Update `manifest.json` with the skill path, canonical source, targets, and target_path
3. Run `./sync.sh` to push it out

## Editing a skill

1. Edit the skill **here** (not in the target repo)
2. Run `./sync.sh` to push changes to all target repos
3. Commit and push both this repo and the target repos
