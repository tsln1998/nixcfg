{ lib, ... }:
path:
let
  target = lib.path.append ../. path;

  candidates = [
    (target + ".nix")
    (target + "/default.nix")
  ];

  isFile = file: builtins.pathExists file && builtins.readFileType file != "directory";
  isConflict = throw "tools.relative: both '${path}.nix' and '${path}/default.nix' exist";
in
lib.findSingle isFile target isConflict candidates
