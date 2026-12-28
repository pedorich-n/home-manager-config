{
  lib,
  writeShellApplication,
  nix,
  nix-forecast,
  jq,
}:
writeShellApplication {
  name = "cache-forecast";

  runtimeInputs = [
    nix
    nix-forecast
    jq
  ];

  meta = {
    description = "Check binary cache coverage for a Home Manager configuration";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.unix;
  };

  text = ''
    if [[ $# -lt 1 ]]; then
      echo "Usage: cache-forecast <home-configuration> [nix-forecast options...]" >&2
      exit 64
    fi

    config_name="$1"
    shift
    flake_ref="''${FLAKE_REF:-.}"

    current_json=$(nix config show --json 2>/dev/null || echo '{}')
    mapfile -t caches < <(
      jq -r '
        [ (.substituters.value? // null), (."extra-substituters".value? // null) ]
        | map(select(. != null) | (if type == "array" then . else [ . ] end))
        | add // []
        | .[]
      ' <<< "$current_json"
    )

    cache_args=()
    declare -A seen=()
    for cache in "''${caches[@]}"; do
      while [[ "$cache" == */ ]]; do
        cache="''${cache%/}"
      done
      if [[ -z "''${seen[$cache]:-}" ]]; then
        seen[$cache]=1
        cache_args+=(-b "$cache")
      fi
    done

    exec nix-forecast -o "''${flake_ref}#homeConfigurations.$config_name" "''${cache_args[@]}" "$@"
  '';
}
