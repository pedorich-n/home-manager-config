{ lib, ... }:
{
  programs.starship = {
    settings = {
      format = lib.mkDefault (
        lib.concatStrings [
          "$shell"
          "$username"
          "$hostname"
          "$directory"
          "$git_branch"
          "$git_commit"
          "$git_state"
          "$git_status"
          "$aws"
          "$python"
          "$nix_shell"
          "$character"
        ]
      );

      right_format = lib.mkDefault (
        lib.concatStrings [
          "$time"
          "$cmd_duration"
          "$status"
        ]
      );

      add_newline = lib.mkDefault false;

      aws = {
        disabled = lib.mkDefault false;
        format = lib.mkDefault "on [$symbol($profile )(\\[$duration\\] )]($style)";
        symbol = lib.mkDefault " ";
      };

      directory = {
        disabled = lib.mkDefault false;
        truncation_length = lib.mkDefault 3;
        truncation_symbol = lib.mkDefault "…/";
        truncate_to_repo = lib.mkDefault false;
      };

      git_branch = {
        disabled = lib.mkDefault false;
        truncation_length = lib.mkDefault 15;
      };

      git_commit = {
        disabled = lib.mkDefault false;
        only_detached = lib.mkDefault true;
        tag_disabled = lib.mkDefault true;
      };

      git_status = {
        disabled = lib.mkDefault false;
        stashed = lib.mkDefault "";
      };

      nix_shell = {
        format = lib.mkDefault "via [$symbol]($style) ";
        disabled = lib.mkDefault false;
        heuristic = lib.mkDefault true;
        style = lib.mkDefault "cyan";
        symbol = lib.mkDefault " ";
      };

      time = {
        disabled = lib.mkDefault false;
      };

      shell = {
        disabled = lib.mkDefault false;
        format = lib.mkDefault "[$indicator]($style)";
        bash_indicator = lib.mkDefault "bsh ";
        zsh_indicator = lib.mkDefault "";
      };

      status = {
        disabled = lib.mkDefault false;
      };

      python = {
        format = lib.mkDefault "via [$symbol$pyenv_prefix($version )]($style)";
        disabled = lib.mkDefault false;
        symbol = lib.mkDefault " ";
      };

      hostname = {
        ssh_only = lib.mkDefault true;
        ssh_symbol = lib.mkDefault "@";
        format = lib.mkDefault "[$ssh_symbol$hostname]($style) ";
        disabled = lib.mkDefault false;
      };

      username = {
        format = lib.mkDefault "[$user]($style)";
        show_always = lib.mkDefault false;
        disabled = lib.mkDefault false;
      };
    };
  };
}
