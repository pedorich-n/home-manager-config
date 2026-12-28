{
  config,
  lib,
  pkgs,
  ...
}:
{
  home = {
    homeDirectory = lib.mkDefault "/Users/${config.home.username}";

    packages = [
      pkgs.coreutils-full
    ];
  };
}
