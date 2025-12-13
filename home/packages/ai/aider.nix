{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Aider - AI Pair Programming ===
    # AI-powered coding assistant in terminal
    # Command: aider <files>
    # Features: Edit files, git integration, GPT-4/Claude support
    # License: Apache 2.0
    # Docs: https://aider.chat
    aider-chat
  ];
}
