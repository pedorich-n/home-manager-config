{
  pkgs,
  lib,
  ...
}:
{
  home = {
    stateVersion = lib.mkDefault "26.05";

    # Make programs use XDG directories for their config files
    preferXdgDirectories = lib.mkDefault true;

    packages = with pkgs; [
      # keep-sorted start
      curl # HTTP client
      dig # DNS lookup utility
      file # Program that shows the type of files
      gdu # Fast disk usage analyser
      gnused # GNU Stream EDitor
      tree # Recursive directory listing
      # keep-sorted end
    ];

    sessionVariables = {
      PAGER = lib.mkDefault "less -R"; # Enable colors in less
      HOSTNAME = lib.mkDefault "$(hostname)";
    };

    shellAliases = {
      ll = "ls --all --classify --human-readable --color --group-directories-first -l";
    };

    shell = {
      enableBashIntegration = lib.mkDefault true;
      enableZshIntegration = lib.mkDefault true;
    };
  };

}
