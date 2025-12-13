{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Codex ===
    # Lightweight coding agent for terminal
    # Command: codex
    # Features: Terminal-based AI coding assistance
    # License: Apache 2.0
    codex
  ];
}