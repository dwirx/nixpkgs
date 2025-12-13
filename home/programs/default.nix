{ pkgs, ... }: {
  imports = [
    ./git.nix
    ./zsh.nix
    ./tmux.nix
    ./starship.nix
    ./fish.nix
    ./btop.nix
    ./tools.nix
    ./gpg.nix
  ];

  programs.home-manager.enable = true;
}
