{
  lib,
  ...
}:
{
  options = with lib; {
    custom.globalIgnores = mkOption {
      type = with types; listOf nonEmptyStr;
      default = [ ];
      description = "List of global ignores for all programs, like .gitignore";
    };
  };
}
