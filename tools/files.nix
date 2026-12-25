{ lib, ... }:
path:
let
  files = lib.filterAttrs (
    name: type: type != "directory" && name != "default.nix" && lib.hasSuffix ".nix" name
  ) (builtins.readDir path);
in
map (name: path + "/${name}") (builtins.attrNames files)
