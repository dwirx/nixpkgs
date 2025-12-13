{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === OpenCode ===
    # AI coding agent built for terminal
    # Command: opencode
    # Features: TypeScript/JS core, Go TUI, interactive AI
    # License: MIT
    # Docs: https://github.com/opencode-ai/opencode
    opencode
  ];
}