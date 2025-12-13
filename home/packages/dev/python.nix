{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Python Development ===
    python3           # Python 3 interpreter
    python3Packages.pip
    python3Packages.virtualenv
  ];
}
