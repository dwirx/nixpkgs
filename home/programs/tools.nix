{ ... }: {
  programs = {
    # Modern ls replacement (using eza instead of lsd)
    eza.enable = true;

    # Directory jumping
    zoxide.enable = true;

    # Colored ls output
    dircolors.enable = true;

    # Better shell (enabled for direnv)
    bash.enable = true;

    # Neovim
    neovim.enable = true;

    # Environment management
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
