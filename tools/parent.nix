{ lib, ... }:
path:
let
  parent = dirOf path + "/default.nix";
in
lib.optional (builtins.pathExists parent) parent
