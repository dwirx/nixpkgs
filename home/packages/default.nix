{ pkgs, lib, ... }:
let
  # Load development tools configuration
  devConfig = import ./dev-config.nix;
  # Load AI tools configuration
  aiConfig = import ./ai-config.nix;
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
  ++ lib.optional devConfig.enableGo ./dev/go.nix
  # Automatically import AI tools based on config
  ++ lib.optional aiConfig.enableGeminiCLI ./ai/gemini.nix
  ++ lib.optional aiConfig.enableClaudeCode ./ai/claude-code.nix
  ++ lib.optional aiConfig.enableCursorCLI ./ai/cursor-cli.nix
  ++ lib.optional aiConfig.enableOpenCode ./ai/opencode.nix
  ++ lib.optional aiConfig.enableCodex ./ai/codex.nix
  ++ lib.optional aiConfig.enableAider ./ai/aider.nix;
}
