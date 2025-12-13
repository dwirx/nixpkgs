{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Claude Code ===
    # Anthropic's AI coding assistant for terminal
    # Command: claude "your prompt"
    # Features: Understands codebase, agentic coding, fast
    # License: Unfree (requires allowUnfree in config)
    # Docs: https://docs.anthropic.com/en/docs/claude-code
    claude-code
  ];
}