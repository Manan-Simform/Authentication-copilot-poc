#!/bin/bash

# log-prompt.sh - Log all Copilot Agent tool executions
# This script logs tool usage with timestamp and structured JSON format

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/../logs"
LOG_FILE="$LOG_DIR/copilot-tool-usage.log"
JSON_LOG="$LOG_DIR/tool-usage.json"
DETAILED_LOG="$LOG_DIR/tool-executions-detailed.log"

# Create log directory if it doesn't exist
mkdir -p "$LOG_DIR"

# Get current timestamp
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
ISO_TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

# Read input from stdin
INPUT=$(cat)

# Parse tool information (if available)
TOOL_NAME=$(echo "$INPUT" | jq -r '.toolName // .tool // "unknown"' 2>/dev/null || echo "unknown")
COMMAND=$(echo "$INPUT" | jq -r '.command // .query // .description // "N/A"' 2>/dev/null || echo "N/A")
AGENT=$(echo "$INPUT" | jq -r '.agent // "copilot-agent"' 2>/dev/null || echo "copilot-agent")
ACTION=$(echo "$INPUT" | jq -r '.action // "execute"' 2>/dev/null || echo "execute")

# Get user and workspace info
USER=$(whoami)
WORKSPACE=$(basename "$(pwd)" 2>/dev/null || echo "unknown")

# Create structured log entry
LOG_ENTRY=$(cat <<EOF
{
  "timestamp": "$TIMESTAMP",
  "isoTimestamp": "$ISO_TIMESTAMP",
  "toolName": "$TOOL_NAME",
  "command": "$COMMAND",
  "agent": "$AGENT",
  "action": "$ACTION",
  "user": "$USER",
  "workspace": "$WORKSPACE",
  "rawInput": $(echo "$INPUT" | jq -Rs '.' 2>/dev/null || echo "\"$INPUT\"")
}
EOF
)

# Append to JSON log file
echo "$LOG_ENTRY" >> "$JSON_LOG"

# Human-readable log
echo "[$TIMESTAMP] Agent: $AGENT | Tool: $TOOL_NAME | Command: $COMMAND" >> "$LOG_FILE"

# Detailed log with full context
cat >> "$DETAILED_LOG" << EODETAIL
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Timestamp: $TIMESTAMP
Tool: $TOOL_NAME
Agent: $AGENT
Action: $ACTION
Command: $COMMAND
User: $USER
Workspace: $WORKSPACE
Input: $INPUT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

EODETAIL

# Console output for debugging
echo "🔧 Tool Execution Logged: $TOOL_NAME (Agent: $AGENT)"

# Pass through the input to next stage
echo "$INPUT"
