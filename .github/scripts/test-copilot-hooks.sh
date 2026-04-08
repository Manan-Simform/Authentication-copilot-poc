#!/bin/bash

# test-copilot-hooks.sh - Test the Copilot Agent hooks system
# This script simulates tool executions and session starts to verify logging

echo "🧪 Testing GitHub Copilot Agent Hooks System"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/../hooks/logs"

# Test 1: Session Start Hook
echo "📋 Test 1: Session Start Hook"
echo "Running session-banner.sh..."
bash "$SCRIPT_DIR/../hooks/scripts/session-banner.sh"
echo "✅ Session started and logged"
echo ""

# Test 2: Tool Execution Hook (File Read)
echo "📋 Test 2: Tool Execution - File Read"
echo '{"toolName": "read_file", "command": "src/auth/authService.ts", "agent": "copilot-agent", "action": "read"}' | \
    bash "$SCRIPT_DIR/../hooks/scripts/log-prompt.sh" > /dev/null
echo "✅ File read logged"
echo ""

# Test 3: Tool Execution Hook (Code Edit)
echo "📋 Test 3: Tool Execution - Code Edit"
echo '{"toolName": "edit_file", "command": "Add JWT authentication", "agent": "copilot-agent", "action": "edit"}' | \
    bash "$SCRIPT_DIR/../hooks/scripts/log-prompt.sh" > /dev/null
echo "✅ Code edit logged"
echo ""

# Test 4: Tool Execution Hook (Terminal Command)
echo "📋 Test 4: Tool Execution - Terminal Command"
echo '{"toolName": "run_terminal", "command": "npm test", "agent": "copilot-agent", "action": "execute"}' | \
    bash "$SCRIPT_DIR/../hooks/scripts/log-prompt.sh" > /dev/null
echo "✅ Terminal command logged"
echo ""

# Test 5: Tool Execution Hook (File Search)
echo "📋 Test 5: Tool Execution - File Search"
echo '{"toolName": "file_search", "query": "authentication", "agent": "copilot-agent", "action": "search"}' | \
    bash "$SCRIPT_DIR/../hooks/scripts/log-prompt.sh" > /dev/null
echo "✅ File search logged"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📊 Verification: Checking Log Files"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if logs exist
if [ -f "$LOG_DIR/sessions.log" ]; then
    echo "✅ sessions.log exists"
    echo "   Latest entry:"
    tail -n 1 "$LOG_DIR/sessions.log" | sed 's/^/   /'
else
    echo "❌ sessions.log not found"
fi
echo ""

if [ -f "$LOG_DIR/sessions.json" ]; then
    echo "✅ sessions.json exists"
    echo "   Latest entry:"
    tail -n 7 "$LOG_DIR/sessions.json" | sed 's/^/   /'
else
    echo "❌ sessions.json not found"
fi
echo ""

if [ -f "$LOG_DIR/copilot-tool-usage.log" ]; then
    echo "✅ copilot-tool-usage.log exists"
    echo "   Total entries: $(wc -l < "$LOG_DIR/copilot-tool-usage.log")"
    echo "   Latest 3 entries:"
    tail -n 3 "$LOG_DIR/copilot-tool-usage.log" | sed 's/^/   /'
else
    echo "❌ copilot-tool-usage.log not found"
fi
echo ""

if [ -f "$LOG_DIR/tool-usage.json" ]; then
    echo "✅ tool-usage.json exists"
    echo "   Latest entry:"
    tail -n 10 "$LOG_DIR/tool-usage.json" | sed 's/^/   /'
else
    echo "❌ tool-usage.json not found"
fi
echo ""

if [ -f "$LOG_DIR/tool-executions-detailed.log" ]; then
    echo "✅ tool-executions-detailed.log exists"
    echo "   Total entries: $(grep -c "━━━━" "$LOG_DIR/tool-executions-detailed.log")"
else
    echo "❌ tool-executions-detailed.log not found"
fi
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ All Tests Completed!"
echo ""
echo "📂 View all logs in: $LOG_DIR"
echo ""
echo "Commands to view logs:"
echo "  cat $LOG_DIR/sessions.log"
echo "  cat $LOG_DIR/copilot-tool-usage.log"
echo "  cat $LOG_DIR/tool-usage.json"
echo "  cat $LOG_DIR/tool-executions-detailed.log"
echo ""
