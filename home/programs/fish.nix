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
    };
  };
}
