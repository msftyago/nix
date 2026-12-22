{
  pkgs
,...
}:
let
  h = pkgs.haskell.packages."ghc912";
in
{
  environment.systemPackages = [
    h.ghc
    h.cabal-install
    h.haskell-language-server
    h.cabal-fmt
    h.fourmolu
  ];
}
