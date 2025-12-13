{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Development ===
    bun
    nodejs
    cargo

    # === Modern CLI Tools ===
    bat           # cat replacement with syntax highlighting
    eza           # modern ls replacement with git integration
    fd            # modern find replacement
    ripgrep       # grep replacement (faster)
    jq            # JSON processor
    fzf           # fuzzy finder
    zoxide        # smarter cd command
    lazygit       # git TUI

    # === System Tools ===
    vim
    gdu           # disk usage analyzer
    btop          # modern htop replacement

    # === File Management ===
    ranger        # file manager
    trash-cli     # safe rm
    unzip

    # === Shell Utilities ===
    zsh-autosuggestions
    zsh-syntax-highlighting
    fzf-zsh
    neofetch
    man

    # === Environment ===
    direnv
    nix-direnv
  ];
}
