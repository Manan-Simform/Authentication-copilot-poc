# GitHub Copilot Agent Hooks

## Overview

This repository has GitHub Copilot Agent hooks configured to log all tool executions and session starts for security and audit purposes.

## Configuration

**File:** `.github/hooks/security.json`

The hooks system includes:
- **`sessionStart`**: Logs when agent sessions begin
- **`preToolUse`**: Logs all tool executions (file reads, edits, commands, etc.)

## Log Files

All logs are stored in `.github/hooks/logs/`:

- `sessions.log` - Human-readable session history
- `sessions.json` - Session data in JSON format
- `copilot-tool-usage.log` - Tool usage in human-readable format
- `tool-usage.json` - Tool usage in JSON format
- `tool-executions-detailed.log` - Detailed execution logs

## Usage

### Test the Hooks System

```bash
./.github/scripts/test-copilot-hooks.sh
```

### View All Logs

```bash
./.github/scripts/view-logs.sh
```

### Monitor in Real-Time

```bash
tail -f .github/hooks/logs/copilot-tool-usage.log
```

### Use with Copilot Agent

1. Open GitHub Copilot Chat in VS Code: `Ctrl+Shift+I`
2. Assign a task: `@workspace implement a new feature`
3. Copilot will use tools (all logged automatically!)
4. Review logs: `./.github/scripts/view-logs.sh`

## What Gets Logged

### Session Starts
- Session ID
- Timestamp
- User
- Repository
- Git branch

### Tool Executions
- Tool name (read_file, edit_file, run_terminal, etc.)
- Command/Query
- Agent name
- Action type
- User and workspace
- Timestamps

## Security

All Copilot Agent activity is tracked for:
- ✅ Audit trail
- ✅ Security monitoring
- ✅ Usage analysis
- ✅ Compliance

## Files

```
.github/
├── hooks/
│   ├── security.json              # Hook configuration
│   ├── scripts/
│   │   ├── log-prompt.sh          # Tool execution logger
│   │   └── session-banner.sh      # Session logger
│   └── logs/                      # All logs stored here
└── scripts/
    ├── test-copilot-hooks.sh      # Test the hooks
    └── view-logs.sh               # View all logs
```

## Quick Commands

```bash
# Test hooks
./.github/scripts/test-copilot-hooks.sh

# View logs
./.github/scripts/view-logs.sh

# Watch live
tail -f .github/hooks/logs/copilot-tool-usage.log

# Count executions
wc -l .github/hooks/logs/copilot-tool-usage.log
```
