#!/usr/bin/env bash
# claude-lean.sh — Minimal startup context, full Claude Code functionality, cloud models
# Strips plugins, synced claude.ai skills/plugins, connectors and artifacts.
# Keeps every built-in tool, bundled skills (/code-review, /init, ...), workflows, remote control.
# Run: bash claude-lean.sh   |   Revert: bash claude-fullplugins.sh

set -euo pipefail

CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
SETTINGS="$CLAUDE_DIR/settings.json"
BACKUP="$CLAUDE_DIR/settings.full-plugins.json"

if [ ! -f "$SETTINGS" ]; then
  echo "ERROR: $SETTINGS not found."
  exit 1
fi

# Same backup file as claude-barebones.sh, so claude-fullplugins.sh restores either mode
if [ ! -f "$BACKUP" ]; then
  cp "$SETTINGS" "$BACKUP"
  echo "Backed up current config to: $BACKUP"
else
  echo "Backup already exists at: $BACKUP (not overwriting)"
fi

cat > "$SETTINGS" << 'EOF'
{
  "model": "opus",
  "enabledPlugins": {},
  "effortLevel": "medium",
  "tui": "fullscreen",
  "agentPushNotifEnabled": false,
  "syncClaudeAiSkills": false,
  "syncClaudeAiPlugins": false,
  "disableClaudeAiConnectors": true,
  "disableArtifact": true
}
EOF

echo ""
echo "=== LEAN MODE ACTIVE (cloud models) ==="
echo "Removed: all plugins (and their skills/hooks), statusLine, local-model env"
echo "Off:     synced claude.ai skills/plugins, claude.ai connectors, artifacts"
echo "Kept:    all built-in tools, bundled skills, workflows, remote control"
echo ""
echo "Restart Claude Code for changes to take effect."
echo "To revert: bash claude-fullplugins.sh"
