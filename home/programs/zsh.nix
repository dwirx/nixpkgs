{ lib, pkgs, ... }: {
  programs.zsh = {
    enable = true;
    
    # Enable autosuggestions & syntax highlighting (native Home Manager)
    autosuggestion.enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = true;
    
    # Vi mode as default
    defaultKeymap = "viins";
    
    # History configuration
    history = {
      size = 10000;
      path = "$HOME/.zsh_history";
      ignoreDups = true;
      share = true;
    };

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"           # Git aliases & completions
        "sudo"          # Press ESC twice to add sudo
        "vi-mode"       # Vi mode indicator
        "z"             # Jump to frequent directories
        "colored-man-pages"  # Colorful man pages
        "command-not-found"  # Suggest package for missing commands
      ];
    };

    shellAliases = {
      # File listing (eza - modern ls)
      ls = lib.mkForce "eza";
      la = lib.mkForce "eza -a";
      l = lib.mkForce "eza -alh";
      ll = lib.mkForce "eza -al";
      lt = lib.mkForce "eza --tree";
      lta = lib.mkForce "eza -a --tree";

      # Safe operations
      cp = "cp -iv";
      rm = "trash-put";

      # Tool replacements
      cat = "bat";
      vim = "nvim";
      grep = "rg";

      # Shortcuts
      g = "git";
      lg = "lazygit";
      nf = "neofetch";
      mans = ''man -k . | cut -d " " -f 1 | fzf -m --preview "man {1}"'';

      # Nix & Home Manager shortcuts
      hm = "home-manager";
      hms = "home-manager switch --flake ~/.config/nixpkgs#hades";
      hmu = "nix flake update ~/.config/nixpkgs && home-manager switch --flake ~/.config/nixpkgs#hades";
      nixconf = "cd ~/.config/nixpkgs";
      nixedit = "cd ~/.config/nixpkgs && \$EDITOR .";
    };

    initContent = lib.mkBefore ''
      # Nix PATH setup
      if [ -e $HOME/.nix-profile/etc/profile.d/nix.sh ]; then
        source $HOME/.nix-profile/etc/profile.d/nix.sh
      fi
      if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
        source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
      fi

      # Vi mode config
      VI_MODE_RESET_PROMPT_ON_MODE_CHANGE=true
      VI_MODE_SET_CURSOR=true
      MODE_INDICATOR="%F{yellow}+%f"
      KEYTIMEOUT=15
      VI_MODE_PROMPT_INFO=true

      # Template flake copy function
      copy_flake() {
        echo "Pilih folder template:"
        select folder in ~/.config/nixpkgs/template/* "Keluar"; do
          if [ "$folder" = "Keluar" ]; then
            echo "Keluar."
            break
          elif [ -n "$folder" ] && [ -d "$folder" ]; then
            cp "$folder/flake.nix" ./
            echo "flake.nix disalin dari $folder"
            break
          else
            echo "Pilihan tidak valid."
          fi
        done
      }
      alias Tflake=copy_flake
    '';
  };
}
