{
  lib,
  ...
}:
{
  programs.starship.settings = {
    format = lib.concatStrings [
      "$shell"
      "$shlvl"
      "$username"
      "$hostname"
      "$directory"
      "$git_branch"
      "$git_commit"
      "$git_state"
      "$git_status"
      "$aws"
      "$nix_shell"
      "$character"
    ];

    aws = {
      disabled = false;
      format = "on [$symbol($profile )(\\[$duration\\] )]($style)";
      symbol = " ";
    };
  };
}
