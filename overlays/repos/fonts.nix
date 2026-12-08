{ inputs, ... }:
final: prev:
let
  pkgs' = inputs.cjk-fonts.overlays.default final prev;
in
{
  cjk-fonts = {
    inherit (pkgs'.takushunPackages) wenyuan-rounded-sc;
  };
}
