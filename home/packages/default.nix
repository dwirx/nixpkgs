{ pkgs, lib, ... }:
let
  # Load development tools configuration
  devConfig = import ./dev-config.nix;
in
{
  imports = [
    ./system.nix
    ./cli-tools.nix
    ./shell-utils.nix
  ]
  # Automatically import development tools based on config
  ++ lib.optional devConfig.enableNodeJS ./dev/nodejs.nix
  ++ lib.optional devConfig.enableRust ./dev/rust.nix
  ++ lib.optional devConfig.enableBun ./dev/bun.nix
  ++ lib.optional devConfig.enablePython ./dev/python.nix
  ++ lib.optional devConfig.enableGo ./dev/go.nix;
}
