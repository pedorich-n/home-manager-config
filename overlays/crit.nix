{
  inputs,
}:
final: _prev: {
  crit = inputs.crit.packages.${final.stdenv.hostPlatform.system}.default;
}
