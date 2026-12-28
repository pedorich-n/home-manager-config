{
  lib,
  ...
}:
{
  programs.plasma.krunner = {
    position = lib.mkDefault "center";
    historyBehavior = lib.mkDefault "enableSuggestions";
    shortcuts.launch = lib.mkDefault "Meta";
  };
}
