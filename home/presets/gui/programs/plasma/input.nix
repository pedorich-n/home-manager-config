{
  lib,
  ...
}:
{
  programs.plasma.input = {
    keyboard = {
      numlockOnStartup = lib.mkDefault "on";
    };
  };
}
