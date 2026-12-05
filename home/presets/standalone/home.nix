{
  config,
  lib,
  ...
}:
let
  nixPkg = config.nix.package;
in
{
  home = {
    packages = lib.optional (nixPkg != null) nixPkg;
  };
}
