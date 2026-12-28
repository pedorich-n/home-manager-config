{
  lib,
  ...
}:
{
  programs.plasma.powerdevil = {
    batteryLevels = {
      lowLevel = lib.mkDefault 30;
      criticalLevel = lib.mkDefault 5;
    };

    AC = {
      powerButtonAction = lib.mkDefault "sleep";

      autoSuspend = {
        action = lib.mkDefault "sleep";
        idleTimeout = lib.mkDefault 3600;
      };

      dimDisplay = {
        enable = lib.mkDefault true;
        idleTimeout = lib.mkDefault 1200;
      };

      turnOffDisplay = {
        idleTimeout = lib.mkDefault 1800;
        idleTimeoutWhenLocked = lib.mkDefault 20;
      };
    };

    battery = {
      powerButtonAction = lib.mkDefault "showLogoutScreen";
      displayBrightness = lib.mkDefault 90;

      dimDisplay = {
        enable = lib.mkDefault true;
        idleTimeout = lib.mkDefault 120;
      };

      turnOffDisplay = {
        idleTimeout = lib.mkDefault 300;
        idleTimeoutWhenLocked = lib.mkDefault 20;
      };
    };

    lowBattery = {
      powerButtonAction = lib.mkDefault "showLogoutScreen";
      displayBrightness = lib.mkDefault 70;
      powerProfile = lib.mkDefault "powerSaving";

      dimDisplay = {
        enable = lib.mkDefault true;
        idleTimeout = lib.mkDefault 60;
      };

      turnOffDisplay = {
        idleTimeout = lib.mkDefault 120;
        idleTimeoutWhenLocked = lib.mkDefault 20;
      };
    };
  };

}
