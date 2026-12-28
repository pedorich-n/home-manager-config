{
  pkgs,
  ...
}:
{
  home = {
    packages = with pkgs; [
      nixd # A better NIX language server
      nix-tree # Interactive NIX dependency graph
      nixfmt # Official NIX code formatter
    ];
  };
}
