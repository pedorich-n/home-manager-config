{
  pkgs,
  lib,
  opencodeLib,
  ...
}:
let
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
  isLinux = pkgs.stdenv.hostPlatform.isLinux;

  scratchDir =
    if isDarwin then
      # Apparently not all processes inherit `TMPDIR`, so `getconf` is more reliable
      "$(getconf DARWIN_USER_TEMP_DIR)opencode"
    else if isLinux then
      "/tmp/opencode"
    else
      throw "Unexpected hostPlatform!";

  permissionsScratchDir =
    if isDarwin then
      "{env:TMPDIR}opencode/*" # TMPDIR ends in a slash on Darwin
    else if isLinux then
      "/tmp/opencode/*"
    else
      throw "Unexpected hostPlatform!";
in
{

  xdg.configFile = {
    "opencode/rules/nix.md".source = ./rules/nix.md;

    "opencode/opencode-status-line.json".text = builtins.toJSON {
      surface = "prompt.footer.status";
      cap = {
        mode = "none";
      };
      readings = [ "cumulative" ];
      usage = {
        warnAt = 60;
        dangerAt = 80;
        segments = [
          "shells"
          "context"
          "cache"
          "meter"
          "cost"
        ];
      };
    };

    "opencode/oh-my-opencode-slim/orchestrator_append.md".text = ''
      ## Delegation handover

      When you delegate, hand over what you have already established: paths, line
      references, and the conclusions you reached. A delegate that re-derives them
      pays for the same work twice.

      If a delegation may create temporary files, include the exact scratch path
      in the brief: `mktemp -d "${scratchDir}/session.XXXXXX"`, never the system
      temp directory itself. The shell's `TMPDIR` may not point at the approved
      scratch root, so a bare `mktemp` can land outside it.
    '';
  };

  programs.opencode = {
    enable = lib.mkDefault true;
    mutableSettings = lib.mkDefault true;
    enableMcpIntegration = lib.mkDefault true;

    settings = {
      permissions = lib.mkMerge [
        (lib.mkBefore (
          lib.flatten [
            (lib.singleton {
              action = "external_directory";
              resource = "*";
              effect = "ask";
            })
            (lib.singleton {
              action = "external_directory";
              resource = "/tmp/*";
              effect = "deny";
            })
            (opencodeLib.mkExternalDirectoryPermissions {
              path = permissionsScratchDir;
              action = "edit";
            })
            (opencodeLib.mkExternalDirectoryPermissions {
              path = "/nix/store/*";
            })
            (opencodeLib.mkExternalDirectoryPermissions {
              path = "~/.local/share/opencode/*";
            })
            (opencodeLib.mkShellPermission {
              command = "dd *";
              effect = "deny";
            })
            (opencodeLib.mkShellPermission {
              command = "truncate *";
              effect = "deny";
            })
            (opencodeLib.mkShellPermission {
              command = "shred *";
              effect = "deny";
            })
            (opencodeLib.mkShellPermission {
              command = "find * -delete";
              effect = "deny";
            })
          ]
        ))

        (lib.mkAfter (
          lib.flatten [
            (lib.map
              (resource: {
                action = "read";
                inherit resource;
                effect = "deny";
              })
              [
                "*.env"
                "*.env.*"
              ]
            )

            (lib.map
              (action: {
                inherit action;
                resource = "*";
                effect = "deny";
              })
              [
                "quota_*"
                "opencode_*"
              ]
            )
          ]
        ))
      ];

      plugins = [
        "oh-my-opencode-slim@3.0.11"
        "@slkiser/opencode-quota@latest"
        {
          package = "opencode-handoff@latest";
          options = {
            attachFiles = false;
          };
        }
        "opencode-rules@2.0.0"
      ];

      # DeepSeek V4.1 Flash degrades well below its advertised 1M context (~300-400K)
      # declaring 600K aligns compaction and statusline thresholds with that effective limit.
      providers = {
        "opencode-go".models."deepseek-v4.1-flash".limit.context = 600000;
      };
    };

    cli = {
      plugins = [
        "@mohak34/opencode-notifier"
        "-opencode.notifications"
        "@rashidrazak/opencode-status-line"
        "-opencode.sidebar.context"
        "-opencode.prompt.footer"
      ];
    };

    context = lib.mkMerge [
      (lib.mkBefore ''
        # Working rules

        Project AGENTS.md and the existing code win where they conflict with these:
        follow the code and name the contradiction instead of rewriting it to match these rules.

        ## Scope
        Do what was asked and leave the rest of the codebase alone; propose drive-by fixes
        instead of making them. Treat commits, amends, pushes and tags as mine: ask first.

        ## Uncertainty
        Ask when intent is unclear or the action is hard to undo, and batch the questions.
        Routine implementation details don't need asking. State plainly what you verified
        and what you assumed.

        ## Code
        Match the surrounding code's comment density, naming and idiom; keep the reasoning
        for a change in your reply rather than in comments. Prefer targeted reads, and pull
        in whatever else changes the decision — analogous implementations, tests, callers.

        ## Git
        Commit in small atomic steps: one logical change per commit, nothing unrelated riding
        along, and each commit standing on its own.
        Default to one imperative subject line and no body (except trailers);
        put the reasoning in your reply, not in the message. Write a short body only
        when the project requires one or the diff can't convey the reason. Project conventions
        and commit hooks override this.

        ## Environment
        Scratch work goes in `mktemp -d "${scratchDir}/session.XXXXXX"`; keep everything
        inside that directory. Stay inside the project; for any other path, name it and ask.
        If a command is blocked or a path is refused, stop and ask.
      '')
    ];
  };
}
