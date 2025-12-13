{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Google Gemini CLI ===
    # AI agent with Gemini directly in terminal
    # Command: gemini "your prompt"
    # Features: 1M token context, code analysis, multimodal
    # License: Apache 2.0
    # Docs: https://github.com/google-gemini/gemini-cli
    gemini-cli
  ];
}
