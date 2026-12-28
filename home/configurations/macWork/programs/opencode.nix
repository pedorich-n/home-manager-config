{
  opencodeLib,
  ...
}:
{
  xdg.configFile = {
    "opencode/opencode-notifier.json".text = builtins.toJSON (
      opencodeLib.mkNotifierConfig {
        notificationSystem = "ghostty";
        notificationTitle = "OpenCode · {projectName}";
      }
    );
  };

  programs.opencode = {
    settings = {
      permissions = [
        {
          action = "external_directory";
          resource = "$HOME/Work/*";
          effect = "allow";
        }
        {
          action = "edit";
          resource = "$HOME/Work/*";
          effect = "allow";
        }
      ];
    };
  };
}
