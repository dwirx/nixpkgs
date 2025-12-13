{ pkgs, ... }: {
  services.gpg-agent = {
    enable = false;
  };
  
  programs.gpg = {
    enable = false;
  };
}
