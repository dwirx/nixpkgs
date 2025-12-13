{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Bun JavaScript Runtime ===
    bun           # Fast all-in-one JavaScript runtime
  ];
}
