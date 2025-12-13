# 🤖 AI CLI Tools

AI-powered command line tools untuk coding assistance.

## 📦 Available Tools

### ✅ Gemini CLI
**Google's AI Terminal Assistant**
- **Package**: `@google/gemini-cli` (npm)
- **Features**: 
  - 1M token context window
  - Free tier: 60 requests/min, 1000/day
  - Multimodal support
  - Code analysis & generation
- **Usage**: `gemini "your prompt"`
- **Requires**: Node.js enabled

### ✅ Aider
**AI Pair Programming**
- **Package**: `aider-chat` (pip)
- **Features**:
  - Edit files directly
  - Git integration
  - Support multiple AI models (GPT-4, Claude, etc)
  - Code refactoring
- **Usage**: `aider <files>`
- **Docs**: https://aider.chat

### ✅ GitHub Copilot CLI
**GitHub AI Assistant**
- **Package**: `@githubnext/github-copilot-cli` (npm)
- **Features**:
  - Command suggestions
  - Explain shell commands
  - Generate scripts
- **Requires**: GitHub Copilot subscription

## 🚀 Activation

Edit `ai-config.nix`:

```nix
{
  enableGeminiCLI = true;   # Google Gemini CLI
  enableAider = true;        # AI pair programming
  enableCopilotCLI = false;  # GitHub Copilot (requires subscription)
}
```

Then rebuild:
```bash
./hm-rebuild.sh
```

## 💡 Setup & Authentication

### Gemini CLI
```bash
# Authenticate with Google account
gemini auth login

# Test it
gemini "explain this code"
```

### Aider
```bash
# Set API key (choose one)
export OPENAI_API_KEY="your-key"
export ANTHROPIC_API_KEY="your-key"

# Start aider
aider myfile.py
```

### GitHub Copilot CLI
```bash
# Authenticate
github-copilot-cli auth

# Use it
github-copilot-cli suggest "list files"
```

## 🔒 Other AI CLI Tools

**Claude Code** (Anthropic)
```bash
# Install separately
curl -sL https://install.anthropic.com | sh

# Usage
claude "your prompt"
```

**Cursor CLI** (Cursor IDE)
- Built-in with Cursor IDE
- Install Cursor IDE from https://cursor.com
- CLI: `cursor-agent`

## 🎯 Use Cases

### Code Review
```bash
gemini "review this code for security issues" < mycode.js
```

### Debug & Fix
```bash
aider --message "fix the bug in this function" buggy.py
```

### Generate Tests
```bash
gemini "generate unit tests for this function" < function.ts
```

### Explain Commands
```bash
github-copilot-cli explain "tar -xzvf file.tar.gz"
```

## 📚 Tips

1. **Start with Gemini CLI** - Free, powerful, easy to use
2. **Aider for editing** - Best for direct file manipulation
3. **Combine with IDE** - Use CLI for quick tasks, IDE for complex work
4. **Set API keys** - Store in `.env` or use environment variables
