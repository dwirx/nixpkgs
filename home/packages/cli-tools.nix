{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Modern CLI Tools ===
    bat           # cat replacement with syntax highlighting
    eza           # modern ls replacement with git integration
    fd            # modern find replacement
    ripgrep       # grep replacement (faster)
    jq            # JSON processor
    fzf           # fuzzy finder
    zoxide        # smarter cd command
    lazygit       # git TUI
  ];
}
