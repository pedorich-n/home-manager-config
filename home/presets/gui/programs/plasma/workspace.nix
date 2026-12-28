{
  config,
  lib,
  ...
}:
let
  #LINK - pkgs/home-manager/custom-wallpapers/package.nix
  wallpaperPath = "${config.home.profileDirectory}/share/wallpapers/green-leaves.jpg";
in
{

  programs.plasma = {
    configFile = {
      "Kvantum/kvantum.kvconfig" = {
        General.theme = lib.mkDefault "catppuccin-latte-green";
      };

      "kdeglobals" = {
        General.accentColorFromWallpaper = lib.mkDefault true;
      };

      "klassy/klassyrc" = {
        Global = {
          LookAndFeelSet = lib.mkDefault "Catppuccin-Latte-Green";
        };
        SystemIconGeneration = {
          KlassyDarkIconThemeInherits = lib.mkDefault "Papirus-Dark";
          KlassyIconThemeInherits = lib.mkDefault "Papirus";
        };
        ButtonColors = {
          ButtonBackgroundColorsActive = lib.mkDefault "AccentTrafficLights";
          ButtonBackgroundColorsInactive = lib.mkDefault "AccentTrafficLights";
          CloseButtonIconColorActive = lib.mkDefault "AsSelected";
          CloseButtonIconColorInactive = lib.mkDefault "AsSelected";
        };

        ButtonSizing = {
          FullHeightButtonSpacingRight = lib.mkDefault 0;
          FullHeightButtonWidthMarginRight = lib.mkDefault 10;
        };

        Windeco = {
          ButtonIconStyle = lib.mkDefault "CairnCentered";
          ButtonShape = lib.mkDefault "ShapeFullHeightRoundedRectangle";
          IconSize = lib.mkDefault "IconMedium";
          MatchTitleBarToApplicationColor = lib.mkDefault true;
          WindowCornerRadius = lib.mkDefault 10;
        };
      };
    };

    workspace = {
      colorScheme = lib.mkDefault "BreezeLight";
      theme = lib.mkDefault "default"; # Breeze
      # Enabling this brings too many dependencies, see: https://github.com/nix-community/plasma-manager/blob/a4b33606111c9/modules/workspace.nix#L569
      # iconTheme = "Papirus-Light";
      widgetStyle = lib.mkDefault "kvantum";
      windowDecorations = {
        theme = lib.mkDefault "Klassy";
        library = lib.mkDefault "org.kde.klassy";
      };
      cursor = {
        size = lib.mkDefault 24;
        theme = lib.mkDefault "Qogir";
      };
      wallpaper = lib.mkDefault wallpaperPath;
    };

    kscreenlocker = {
      appearance = {
        alwaysShowClock = lib.mkDefault true;
        showMediaControls = lib.mkDefault true;
        wallpaper = lib.mkDefault wallpaperPath;
      };
    };
  };
}
