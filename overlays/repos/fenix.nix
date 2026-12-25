{ inputs, ... }:
final: prev:
let
  pkgs' = inputs.fenix.overlays.default final prev;
in
{
  fenix = {
    stable = pkgs'.fenix.stable;
  };
}
