{
  lib,
  ...
}:
{
  programs.plasma.kwin = {
    titlebarButtons = {
      left = lib.mkDefault [ ];

      right = lib.mkDefault [
        "minimize"
        "maximize"
        "close"
      ];
    };

    virtualDesktops = {
      number = lib.mkDefault 2;
    };
  };
}
