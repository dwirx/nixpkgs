{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Editor ===
    vim
    
    # === System Monitoring ===
    btop          # modern htop replacement
    gdu           # disk usage analyzer
    
    # === File Management ===
    ranger        # file manager
    trash-cli     # safe rm
    unzip
    
    # === Utilities ===
    neofetch
    man
    
    # === Environment ===
    direnv
    nix-direnv
  ];
}
