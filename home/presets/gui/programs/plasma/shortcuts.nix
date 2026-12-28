{
  lib,
  ...
}:
{
  programs.plasma.shortcuts = {
    "kwin" = {
      "Switch to Next Desktop" = lib.mkDefault [ "Ctrl+Alt+Right" ];
      "Switch to Previous Desktop" = lib.mkDefault [ "Ctrl+Alt+Left" ];

      "Window to Next Desktop" = lib.mkDefault [ "Ctrl+Alt+Shift+Right" ];
      "Window to Previous Desktop" = lib.mkDefault [ "Ctrl+Alt+Shift+Left" ];
    };
  };
}
