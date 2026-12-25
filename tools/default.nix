inputs: {
  files = import ./files.nix inputs;
  parent = import ./parent.nix inputs;
  scan = import ./scan.nix inputs;
  relative = import ./relative.nix inputs;
}
