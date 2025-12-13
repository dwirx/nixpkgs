{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Cursor CLI ===
    # AI-powered terminal interface from Cursor
    # Command: cursor-agent
    # Features: AI chat, code generation, terminal integration
    # License: Unfree (requires allowUnfree in config)
    # Docs: https://cursor.com/cli
    cursor-cli
  ];
}