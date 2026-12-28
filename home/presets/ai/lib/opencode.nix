{
  _module.args.opencodeLib = {
    mkExternalDirectoryPermissions =
      {
        path,
        extDirEffect ? "allow",
        action ? "read",
        actionEffect ? "allow",
      }:
      [
        {
          action = "external_directory";
          resource = path;
          effect = extDirEffect;
        }
        {
          inherit action;
          resource = path;
          effect = actionEffect;
        }
      ];

    mkShellPermission =
      {
        command,
        effect ? "ask",
      }:
      [
        {
          action = "shell";
          resource = command;
          inherit effect;
        }
      ];

    mkNotifierConfig =
      overrides:
      {
        notification = true;
        sound = false;
        bell = false;
        focusOnClick = false;
        suppressWhenFocused = true;
        minDuration = 10;
        timeout = 5;
        showProjectName = false;
        showSessionTitle = false;

        onClickCommand = {
          enabled = false;
        };

        events = {
          permission = {
            sound = false;
            notification = true;
            bell = false;
          };
          complete = {
            sound = false;
            notification = true;
            bell = false;
          };
          error = {
            sound = false;
            notification = true;
            bell = false;
          };
          question = {
            sound = false;
            notification = true;
            bell = false;
          };
        };
      }
      // overrides;
  };
}
