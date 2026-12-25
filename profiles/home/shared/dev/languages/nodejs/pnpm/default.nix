{
  pkgs,
  config,
  tools,
  ...
}:
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.packages = [
    pkgs.pnpm
  ];

  home.file = {
    ".config/pnpm/config.yaml".text = ''
      updateNotifier: false
    '';
  };

  home.sessionPath = [
    "${config.home.homeDirectory}/.local/share/pnpm/bin"
  ];
}
