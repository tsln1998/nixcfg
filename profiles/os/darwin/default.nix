{
  inputs,
  outputs,
  lib,
  tools,
  ...
}:
{
  imports = [
    inputs.agenix.darwinModules.default
    inputs.catppuccin.darwinModules.catppuccin
    inputs.nix-homebrew.darwinModules.nix-homebrew
    outputs.darwinModules.default
  ]
  ++ tools.parent ./.
  ++ tools.files ./.;

  # Skip local documentation by default to keep the system closure smaller.
  documentation.enable = lib.mkDefault false;

  # Allow macOS administrators to use trusted Nix daemon settings.
  nix.settings.trusted-users = [ "@admin" ];
}
