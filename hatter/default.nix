# Android cross GHCs for Hatter. A cold build takes hours, too long for
# Hatter's CI. We follow the dev branch, and the daily run builds any new GHC.
let
  hatter = builtins.fetchTarball "https://github.com/iphydf/hatter/archive/refs/heads/dev.tar.gz";
  sources = import "${hatter}/npins";
  ghc = androidArch: (import "${hatter}/nix/lib.nix" { inherit sources androidArch; }).ghc;
in
{
  android-ghc-aarch64 = ghc "aarch64";
  android-ghc-armv7a = ghc "armv7a";
}
