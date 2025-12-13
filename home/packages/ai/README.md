# 🤖 AI CLI Tools

AI-powered command line tools untuk coding assistance - **Semua tersedia di nixpkgs!**

## 📦 Available Tools (All from nixpkgs)

### ✅ Gemini CLI
**Google's AI Terminal Assistant** - **ACTIVE**
- **Package**: `gemini-cli` (nixpkgs)
- **Command**: `gemini`
- **Features**: 
  - 1M token context window
  - Free tier: 60 requests/min, 1000/day
  - Multimodal support (images, video, audio)
  - Code analysis & generation
- **License**: Apache 2.0
- **Docs**: https://github.com/google-gemini/gemini-cli

### ○ Claude Code  
**Anthropic's AI Coding Assistant**
- **Package**: `claude-code` (nixpkgs)
- **Command**: `claude`
- **Features**:
  - Understands your codebase
  - Agentic coding capabilities
  - Fast and powerful
- **License**: Unfree (requires `allowUnfree = true`)
- **Docs**: https://docs.anthropic.com/en/docs/claude-code

### ○ Cursor CLI
**AI-Powered Terminal from Cursor**
- **Package**: `cursor-cli` (nixpkgs)
- **Command**: `cursor-agent`
- **Features**:
  - AI chat in terminal
  - Code generation
  - Terminal integration
- **License**: Unfree
- **Docs**: https://cursor.com/cli

### ○ Aider
**AI Pair Programming**
- **Package**: `aider-chat` (nixpkgs)
- **Command**: `aider <files>`
- **Features**:
  - Edit files directly
  - Git integration
  - Support GPT-4, Claude, and more
  - Code refactoring
- **License**: Apache 2.0
- **Docs**: https://aider.chat

### ○ Codex
**Lightweight Coding Agent**
- **Package**: `codex` (nixpkgs)
- **Command**: `codex`
- **Features**:
  - Terminal-based AI coding assistance
  - Lightweight and fast
- **License**: Apache 2.0

### ○ OpenCode
**Terminal AI Coding Agent**
- **Package**: `opencode` (nixpkgs)
- **Command**: `opencode`
- **Features**:
  - TypeScript/JavaScript core
  - Go-based TUI
  - Interactive AI experience
- **License**: MIT
- **Docs**: https://github.com/opencode-ai/opencode

## 🚀 Activation

Edit `home/packages/ai-config.nix`:

```nix
{
  enableGeminiCLI = true;    # Google Gemini CLI ✓
  enableClaudeCode = false;  # Anthropic Claude
  enableCursorCLI = false;   # Cursor CLI
  enableOpenCode = false;    # OpenCode
  enableCodex = false;       # Codex
  enableAider = false;       # Aider
}
```

Then rebuild:
```bash
./hm-rebuild.sh
```

## 💡 Setup & Authentication

### Gemini CLI
```bash
# Authenticate with Google account (free)
gemini auth login

# Test it
gemini "explain this code"

# Interactive mode
gemini
```

### Claude Code
```bash
# Set API key
export ANTHROPIC_API_KEY="your-key"

# Use it
claude "your prompt"
```

### Aider
```bash
# Set API key (choose one)
export OPENAI_API_KEY="your-key"
export ANTHROPIC_API_KEY="your-key"

# Start aider with files
aider myfile.py

# Edit with message
aider --message "add error handling" myfile.py
```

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
