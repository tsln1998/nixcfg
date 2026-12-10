_: _: prev:
let
  inherit (prev.lib) versionAtLeast;

  pkgs' = import ../../packages prev;

  # Pick the newer package version
  newest = p: p': if versionAtLeast p.version p'.version then p else p';
in
pkgs'
// {
  codex = newest pkgs'.codex prev.codex;
}
