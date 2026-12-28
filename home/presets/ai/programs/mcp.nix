{
  pkgs,
  lib,
  ...
}:
{
  programs.mcp = {
    enable = lib.mkDefault true;

    servers = {
      nix = {
        enabled = lib.mkDefault true;
        command = lib.getExe pkgs.mcp-nixos;
      };

      fetch = {
        enabled = lib.mkDefault true;
        command = lib.getExe pkgs.mcp-server-fetch;
      };
    };
  };
}
