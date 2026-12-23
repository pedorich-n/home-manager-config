{
  lib,
  ...
}:
{
  programs.tealdeer = {
    settings = {
      updates = {
        auto_update = lib.mkDefault true;
        auto_update_interval_hours = lib.mkDefault 168; # 1 week
      };

      display = {
        use_pager = lib.mkDefault false;
        compact = lib.mkDefault true;
      };
    };
  };
}
