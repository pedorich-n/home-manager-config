---
name: nix
description: Load once when a session starts touching .nix files or flakes.
---

# Skill: Nix

## New files: stage them in git first

- A flake in a git repository serves only the files git tracks. The moment
  you create a file the flake will read - a `.nix` module, package source,
  script, or `flake.nix` itself - stage it in the same step: create,
  `git add <path>`, then run nix. Untracked files are invisible to
  `nix build`, `nix eval`, `nix flake check`, `nix run`, `nix develop`, and
  every other flake command, even though they exist on disk.
- Stage the file in the repository it belongs to; nested repositories and
  submodules count their own index, not the outer one's.
- `.gitignore`d files are invisible too; use `git add -f` only if the flake
  genuinely needs them.
- Before reporting a nix change done, run `git status`: every file you
  created that the flake reads must be staged.
- Two error shapes mean exactly this:
  - `error: Path 'foo.nix' in the repository "..." is not tracked by Git.`
    Newer Nix prints the `git add` command to run.
  - `error: path '.../file' does not exist`, or
    `file '...' was not found in the Nix store`, for a file that exists on
    disk.
- Never rewrite code to work around these errors; stage the file and
  re-run.

## Syntax traps

- Inside `[ ... ]` each element is one simple expression. Wrap every
  function call, operator expression, or negation in its own parentheses:
  `[ (lib.fn "x") ]`, `[ (a + b) ]`,
  `[ hello (python3.withPackages (ps: [ ps.numpy ])) ]` - never
  `[ lib.fn "x" ]`.
- Missing parentheses are not a syntax error: `[ lib.fn "x" ]` silently
  builds a two-element list (the function and the string) that fails far
  away, depending on where the list lands, as one of:
  - `cannot coerce a function to a string: «lambda ...»`
  - `value is a function while a list was expected`
  - `cannot convert a function to JSON`

  Suspect a missing parenthesis whenever a trace points into list
  handling.

- Do not overcorrect: only list elements need the parentheses. Attribute
  values (`opt = lib.fn "x";`) and `let` bindings take full expressions
  and stay unparenthesized.

## Module system errors

- `The option '...' does not exist. Definition values: ...` - the option
  name is invented or misspelled. Do not pick the next plausible-looking
  name; open the upstream module that declares the option and copy the
  exact path. A trailing hint about declaring an option by placing it
  into config rather than options means an `mkOption` block was written
  into `config`.
- `The option '...' has conflicting definition values:` - the same scalar
  defined in two modules at equal priority. The message lists both
  definitions and the fix:
  `Use lib.mkForce value or lib.mkDefault value to change the priority`
  Pick `mkDefault` for the shared module, `mkForce` for the side that
  must win. Do not delete the other definition to end the conflict.

## Flakes and evaluation

- `builtins.getFlake` on a local path fails with `cannot call 'getFlake'
on unlocked flake reference ... (use --impure to override)`; prefer
  `nix eval .#attr` or add `--impure`. Even then, a `path:` ref copies
  the raw tree - gitignored and untracked files included - and dies on
  stray sockets or FIFOs with `file '...' has an unsupported type`,
  while `.#` refs serve git's tracked view only.
- `--apply` exists on `nix eval`, not on `nix build` (`unrecognised flag
'--apply'`): `nix eval .#attr --apply builtins.attrNames`. To transform a
  build, select the attribute path or use `--expr` with `builtins.mapAttrs`.

## Fixed-output derivations

- On `hash mismatch in fixed-output derivation`, copy the hash from the
  error (`got: sha256-...`) into the `hash` or `*DepsHash` attribute, or
  use `nix build --print-hash` or `nix-prefetch-url` / `nix-prefetch-git`
  / `nix-prefetch-github`. Never invent or increment a hash.

## Debugging

- Re-run with `--show-trace` and read the `... while evaluating` chain
  bottom-up; the last line names the cause.
- `infinite recursion encountered` is usually self-reference: an overlay
  reading `final` or `pkgs` where `prev` is meant, or an option defined in
  terms of itself.
