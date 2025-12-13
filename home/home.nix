{ config, pkgs, ... }: {
  home = {
    username = "hades";
    homeDirectory = "/home/${config.home.username}";
    stateVersion = "25.05";
    enableNixpkgsReleaseCheck = false;
  };

  imports = [
    ./packages.nix
    ./programs
  ];
}
