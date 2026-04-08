# GitHub Copilot Hooks Setup

## 📋 Overview
This setup provides logging and monitoring for GitHub Copilot CLI usage.

## 🔧 How to Use

### Option 1: GitHub Copilot CLI (With Hooks Support)

#### Step 1: Install GitHub CLI & Copilot Extension
```bash
# Install GitHub CLI (if not installed)
# For Linux:
sudo apt install gh  # or brew install gh on macOS

# Install Copilot CLI extension
gh extension install github/gh-copilot
```

#### Step 2: Login
```bash
gh auth login
```

#### Step 3: Use Copilot CLI
```bash
# Ask questions
gh copilot suggest "how to list files in directory"

# Explain commands
gh copilot explain "git rebase -i HEAD~3"
```

**Note:** The hooks in `.github/hooks/security.json` will work with `gh copilot` commands.

---

### Option 2: VS Code Extension Monitoring (Alternative)

Since VS Code Copilot extension doesn't support `.github/hooks/`, here's an alternative approach:

#### Manual Logging Script

Create a wrapper that you can use to monitor your coding session:

```bash
# Run before starting work
./github/hooks/scripts/session-banner.sh

# Logs will be created in .github/hooks/logs/
```

---

## 📊 Log Files

All logs are stored in `.github/hooks/logs/`:

- `copilot-tool-usage.log` - Human-readable tool usage logs
- `tool-usage.json` - Structured JSON logs
- `sessions.log` - Session start/end logs

---

## 🧪 Testing the Setup

### Test 1: Session Banner
```bash
./.github/hooks/scripts/session-banner.sh
```

Expected: Beautiful banner with security reminders ✅

### Test 2: Tool Logging
```bash
# Test log-prompt script
echo '{"toolName": "git", "command": "status"}' | ./.github/hooks/scripts/log-prompt.sh
```

Expected: Log entry in `.github/hooks/logs/` ✅

### Test 3: Check Logs
```bash
# View logs
cat .github/hooks/logs/copilot-tool-usage.log
cat .github/hooks/logs/tool-usage.json
cat .github/hooks/logs/sessions.log
```

---

## 🔥 Production Setup

### Git Hooks Integration (Recommended)

Want to run security checks on actual git operations? Use git hooks:

```bash
# Copy to git hooks directory
cp .github/hooks/scripts/session-banner.sh .git/hooks/post-checkout
chmod +x .git/hooks/post-checkout
```

---

## 📝 VS Code Copilot Alternative: Activity Logging

For VS Code extension logging, use VS Code's built-in telemetry:

1. **Enable Copilot Logging:**
   - Open VS Code Settings
   - Search: "Copilot Log"
   - Enable: `github.copilot.enable.debug`

2. **View Logs:**
   - Command Palette: "GitHub Copilot: Show Output"
   - Or: View → Output → Select "GitHub Copilot"

---

## ⚙️ Environment Variables

Add to your `.zshrc` or `.bashrc`:

```bash
# Copilot session tracking
export COPILOT_SESSION_LOG="$HOME/.copilot-sessions.log"

# Function to log copilot usage
copilot-log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" >> "$COPILOT_SESSION_LOG"
    gh copilot "$@"
}

# Alias
alias ghc='copilot-log'
```

Then use: `ghc suggest "your question"`

---

## 🎯 Summary

| Feature | GitHub Copilot CLI | VS Code Extension |
|---------|-------------------|-------------------|
| `.github/hooks/` support | ✅ Yes | ❌ No |
| Custom scripts | ✅ Yes | ⚠️ Limited |
| Built-in logging | ✅ Yes | ✅ Yes (different method) |

**Recommendation:** Use the scripts manually or with git hooks for now, as VS Code Copilot doesn't support custom hook execution.
