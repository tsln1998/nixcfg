{ lib, ... }:
path:
let
  target = lib.path.append ../. path;

  candidates = [
    (target + ".nix")
    (target + "/default.nix")
  ];

  isFile = file: builtins.pathExists file && builtins.readFileType file != "directory";
in
if isFile target then
  target
else
  lib.findSingle isFile
    (throw "tools.relative: no file '${path}', '${path}.nix' or '${path}/default.nix'")
    (throw "tools.relative: both '${path}.nix' and '${path}/default.nix' exist")
    candidates
