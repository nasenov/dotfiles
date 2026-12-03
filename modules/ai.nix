{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    bubblewrap
    claude-code
    codex
    opencode
  ];
}
