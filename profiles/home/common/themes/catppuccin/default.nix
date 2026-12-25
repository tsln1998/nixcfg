{
  config,
  lib,
  tools,
  ...
}:
{
  imports = tools.parent ./. ++ tools.files ./.;

  # Catppuccin
  catppuccin = {
    enable = true;

    flavor = lib.mkDefault "latte";
    accent = lib.mkDefault "blue";

    bat.enable = lib.mkDefault true;
    bat.flavor = lib.mkDefault "mocha";

    eza.enable = lib.mkDefault true;
    eza.flavor = lib.mkDefault "mocha";

    tmux.enable = lib.mkDefault true;
    tmux.flavor = lib.mkDefault "mocha";

    nvim.enable = lib.mkDefault true;
    nvim.flavor = lib.mkDefault "mocha";

    zellij.enable = lib.mkDefault true;
    zellij.flavor = lib.mkDefault "mocha";

    starship.enable = lib.mkDefault true;
    starship.flavor = lib.mkDefault "mocha";

    atuin.enable = lib.mkDefault true;
    atuin.flavor = lib.mkDefault "mocha";

    btop.enable = lib.mkDefault true;
    btop.flavor = lib.mkDefault "mocha";

    delta.enable = lib.mkDefault config.programs.delta.enable;
    delta.flavor = lib.mkDefault "mocha";

    zsh-syntax-highlighting.enable = lib.mkDefault true;
    zsh-syntax-highlighting.flavor = lib.mkDefault "mocha";

    cache = {
      enable = true;
    };
  };
}
