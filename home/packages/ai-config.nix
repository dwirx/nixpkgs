# ═══════════════════════════════════════════════════════════
# 🤖 AI CLI TOOLS CONFIGURATION  
# ═══════════════════════════════════════════════════════════
# AI-powered command line tools untuk coding assistance
# Set ke `true` untuk mengaktifkan, `false` untuk menonaktifkan
# Semua packages tersedia di nixpkgs!
# ═══════════════════════════════════════════════════════════

{
  # Google Gemini CLI - Free AI terminal assistant
  # Package: gemini-cli (nixpkgs)
  # Command: gemini
  # Features: 1M token context, code analysis, multimodal
  # License: Apache 2.0
  enableGeminiCLI = true;
  
  # Claude Code - Anthropic's AI coding assistant
  # Package: claude-code (nixpkgs)
  # Command: claude
  # Features: Understands codebase, agentic coding
  # License: Unfree (requires allowUnfree = true)
  enableClaudeCode = false;
  
  # Cursor CLI - AI-powered terminal interface
  # Package: cursor-cli (nixpkgs)
  # Command: cursor-agent
  # License: Unfree (requires allowUnfree = true)
  enableCursorCLI = false;
  
  # OpenCode - AI coding agent for terminal
  # Package: opencode (nixpkgs)
  # Command: opencode
  # Features: TypeScript/JS core, Go TUI
  # License: MIT
  enableOpenCode = false;
  
  # Codex - Lightweight coding agent
  # Package: codex (nixpkgs)
  # Command: codex
  # Features: Terminal-based coding assistance
  # License: Apache 2.0
  enableCodex = false;
  
  # Aider - AI pair programming
  # Package: aider-chat (nixpkgs)
  # Command: aider
  # Features: Edit files, git integration, multiple AI models
  # License: Apache 2.0
  enableAider = false;
}
