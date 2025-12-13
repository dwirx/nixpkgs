{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Shell Utilities ===
    zsh-autosuggestions
    zsh-syntax-highlighting
    fzf-zsh
  ];
}
