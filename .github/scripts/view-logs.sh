#!/bin/bash

# view-logs.sh - Easy log viewer for Copilot Agent activity

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/../hooks/logs"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}╔══════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║                                                                  ║${NC}"
echo -e "${CYAN}║         GitHub Copilot Agent - Activity Logs Viewer              ║${NC}"
echo -e "${CYAN}║                                                                  ║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Check if logs directory exists
if [ ! -d "$LOG_DIR" ]; then
    echo -e "${YELLOW}⚠️  No logs directory found. Run a Copilot session first.${NC}"
    exit 1
fi

# Sessions
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}📊 Sessions Log${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
if [ -f "$LOG_DIR/sessions.log" ]; then
    cat "$LOG_DIR/sessions.log"
    echo ""
    echo -e "${BLUE}Total sessions: $(wc -l < "$LOG_DIR/sessions.log")${NC}"
else
    echo "No session logs found."
fi
echo ""

# Tool Usage Summary
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}🔧 Tool Usage Summary${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
if [ -f "$LOG_DIR/copilot-tool-usage.log" ]; then
    echo -e "${BLUE}Total tool executions: $(wc -l < "$LOG_DIR/copilot-tool-usage.log")${NC}"
    echo ""
    echo "Recent tool executions:"
    tail -n 10 "$LOG_DIR/copilot-tool-usage.log"
else
    echo "No tool usage logs found."
fi
echo ""

# Tool Usage by Type
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}📈 Tool Usage by Type${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
if [ -f "$LOG_DIR/tool-usage.json" ]; then
    echo "Tool breakdown:"
    cat "$LOG_DIR/tool-usage.json" | jq -r '.toolName' 2>/dev/null | sort | uniq -c | sort -rn || echo "Error parsing JSON"
else
    echo "No JSON logs found."
fi
echo ""

# Latest Tool Execution Details
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}🔍 Latest Tool Execution (JSON)${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
if [ -f "$LOG_DIR/tool-usage.json" ]; then
    tail -n 10 "$LOG_DIR/tool-usage.json" | jq '.' 2>/dev/null || tail -n 10 "$LOG_DIR/tool-usage.json"
else
    echo "No JSON logs found."
fi
echo ""

echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}💡 Tip: Watch logs in real-time with:${NC}"
echo -e "   ${BLUE}tail -f $LOG_DIR/copilot-tool-usage.log${NC}"
echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
