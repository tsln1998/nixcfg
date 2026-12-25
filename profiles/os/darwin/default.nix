{
  inputs,
  outputs,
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

  documentation.enable = false;
}
