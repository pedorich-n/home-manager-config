{
  pkgs,
  config,
  lib,
  ...
}:
{
  programs.git = {
    package = lib.mkDefault pkgs.git;

    settings = {
      pull.rebase = lib.mkDefault true;
      push.default = lib.mkDefault "simple";
      submodule.recurse = lib.mkDefault true;
    };

    ignores = config.custom.globalIgnores or [ ];
  };
}
