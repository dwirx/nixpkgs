{ ... }: {
  programs.fish = {
    enable = true;
    shellAliases = {
      cp = "cp -iv";
      mv = "mv -iv";
      rm = "trash-put";
      cat = "bat";
      vim = "nvim";
      lg = "lazygit";
      grep = "rg";
      mans = ''man -k . | cut -d " " -f 1 | fzf -m --preview "man {1}"'';
      
      # Nix & Home Manager shortcuts
      hm = "home-manager";
      hms = "home-manager switch --flake ~/.config/nixpkgs#hades";
      hmu = "nix flake update ~/.config/nixpkgs && home-manager switch --flake ~/.config/nixpkgs#hades";
      nixconf = "cd ~/.config/nixpkgs";
      nixedit = "cd ~/.config/nixpkgs && $EDITOR .";
    };
    
    shellInit = ''
      # Nix PATH setup
      if test -e $HOME/.nix-profile/etc/profile.d/nix.sh
        source $HOME/.nix-profile/etc/profile.d/nix.sh
      end
      if test -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
        source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
      end
    '';
  };
}
