# claude-code-barebones

Two scripts that switch Claude Code between a minimal setup for a local model and your full plugin setup.

- **Bare-bones mode** removes all plugins, synced skills and most tool schemas. The goal is a startup context of about 10–15k tokens, so Claude Code can run on a local model with a 64k context window (served by Ollama).
- **Full-plugins mode** puts back your original config.

## Requirements

- Claude Code v2.1.275+ (needed for `syncClaudeAiSkills`)
- Bash (Git Bash on Windows)
- For bare-bones mode: an Ollama server that serves an Anthropic-compatible endpoint

## Usage

```bash
# Switch to bare-bones mode (local model)
bash claude-barebones.sh

# Restore full plugins
bash claude-fullplugins.sh
```

Restart Claude Code after either script.

Both scripts write to `$CLAUDE_CONFIG_DIR/settings.json`, or to `~/.claude/settings.json` if that variable is not set.

## What each script does

### `claude-barebones.sh`

1. Copies your current `settings.json` to `settings.full-plugins.json`. It only does this the first time; an existing backup is never overwritten.
2. Overwrites `settings.json` with a minimal config that:
   - disables all plugins, synced claude.ai skills/plugins, bundled skills, workflows, connectors, artifacts and remote control
   - points Claude Code at a local Ollama model (`qwen3.8:27b-64k`) for the Opus, Sonnet and Haiku slots
   - sets `CLAUDE_CODE_MAX_CONTEXT_TOKENS=65536`
   - denies 33 tools in `permissions.deny`, so their schemas are not loaded into context

Tools that stay available: Bash, Read, Write, Edit, Grep, Glob, Skill, ToolSearch.

### `claude-fullplugins.sh`

- Restores `settings.full-plugins.json` if it exists.
- If there is no backup, it writes a built-in copy of the original full-plugins config instead.

## Configuration

Edit the `env` block in `claude-barebones.sh` to match your setup:

| Variable | Default |
|---|---|
| `ANTHROPIC_BASE_URL` | `http://172.16.169.134:11434` |
| `ANTHROPIC_DEFAULT_{OPUS,SONNET,HAIKU}_MODEL` | `qwen3.8:27b-64k` |
| `CLAUDE_CODE_MAX_CONTEXT_TOKENS` | `65536` |

## Files

| File | Purpose |
|---|---|
| `claude-barebones.sh` | Switches to bare-bones / local-model mode |
| `claude-fullplugins.sh` | Restores the full-plugins config |
| `bkp_settings/settings.json` | Reference copy of the original full-plugins `settings.json` |
| `requirements.txt` | Python dependencies (not used by the scripts) |
