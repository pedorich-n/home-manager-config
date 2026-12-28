{
  config,
  lib,
  pkgs,
  ...
}:
let
  catppuccinVariant = "latte";
  catppuccinAccent = "green";
in
{

  custom.programs.plasma.themes = lib.mkIf config.programs.plasma.enable {
    packages = [
      pkgs.otto-theme
      pkgs.otto-light-theme
      pkgs.whitesur-cursors
      pkgs.custom-wallpapers
      pkgs.papirus-icon-theme
      (pkgs.qogir-icon-theme.override { themeVariants = [ "default" ]; })
      (pkgs.catppuccin-kvantum.override {
        variant = catppuccinVariant;
        accent = catppuccinAccent;
      })
      (pkgs.catppuccin-kde.override {
        flavour = [ catppuccinVariant ];
        accents = [ catppuccinAccent ];
      })
      (pkgs.catppuccin-gtk.override {
        variant = catppuccinVariant;
        accents = [ catppuccinAccent ];
      })
      (pkgs.catppuccin-fcitx5.override {
        withRoundedCorners = true;
      })
    ];
  };
}
