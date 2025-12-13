{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Go Development ===
    go                # Go compiler and tools
  ];
}
