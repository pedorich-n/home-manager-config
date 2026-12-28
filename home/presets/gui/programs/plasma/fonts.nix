{
  config,
  lib,
  pkgs,
  ...
}:
{
  home = lib.mkIf config.programs.plasma.enable {
    packages = [
      pkgs.rubik # UI font
    ];
  };

  programs.plasma.fonts = {
    general = {
      family = lib.mkDefault "Rubik";
      pointSize = lib.mkDefault 11;
    };

    fixedWidth = {
      family = lib.mkDefault "FiraCode Nerd Font Mono";
      pointSize = lib.mkDefault 11;
    };

    small = {
      family = lib.mkDefault "Rubik";
      pointSize = lib.mkDefault 8;
    };

    menu = {
      family = lib.mkDefault "Rubik";
      pointSize = lib.mkDefault 11;
    };

    toolbar = {
      family = lib.mkDefault "Rubik";
      pointSize = lib.mkDefault 9;
    };
  };
}
