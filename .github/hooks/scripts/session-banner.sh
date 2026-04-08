#!/bin/bash

# session-banner.sh - Log when Copilot Agent session starts

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/../logs"
SESSION_LOG="$LOG_DIR/sessions.log"
SESSION_JSON="$LOG_DIR/sessions.json"

# Create log directory
mkdir -p "$LOG_DIR"

# Get session info
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
ISO_TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
SESSION_ID=$(date +%s)
USER=$(whoami)
REPO=$(basename $(git rev-parse --show-toplevel 2>/dev/null) 2>/dev/null || echo "unknown")
GIT_BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")

# Create JSON session record
SESSION_RECORD=$(cat <<EOF
{
  "sessionId": "$SESSION_ID",
  "timestamp": "$TIMESTAMP",
  "isoTimestamp": "$ISO_TIMESTAMP",
  "user": "$USER",
  "repository": "$REPO",
  "branch": "$GIT_BRANCH",
  "event": "session_start",
  "agent": "github-copilot"
}
EOF
)

# Log session start (JSON)
echo "$SESSION_RECORD" >> "$SESSION_JSON"

# Log session start (human-readable)
echo "[$TIMESTAMP] Session ID: $SESSION_ID | User: $USER | Repo: $REPO | Branch: $GIT_BRANCH" >> "$SESSION_LOG"

# Display banner
cat << "EOF"

╔══════════════════════════════════════════════════════════════╗
║                                                              ║
║     🔐 GitHub Copilot Security Session Started 🔐           ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝

EOF

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}📂 Repository:${NC} $REPO"
echo -e "${GREEN}👤 User:${NC} $USER"
echo -e "${GREEN}🕐 Time:${NC} $TIMESTAMP"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

cat << EOF

${YELLOW}⚠️  Security Reminders:${NC}
  ✓ Never commit API keys, passwords, or secrets
  ✓ Review all AI-generated code before using
  ✓ Follow security best practices
  ✓ All tool usage is being logged

${GREEN}📊 Session Logging:${NC}
  • Tool usage → .github/hooks/logs/copilot-tool-usage.log
  • JSON logs  → .github/hooks/logs/tool-usage.json
  • Sessions   → .github/hooks/logs/sessions.log

EOF

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✨ Happy Coding! ✨${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
