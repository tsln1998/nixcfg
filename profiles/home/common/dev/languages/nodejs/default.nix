{
  pkgs,
  config,
  tools,
  ...
}:
let
  inherit (config.home) homeDirectory;
in
{
  imports = tools.parent ./. ++ tools.files ./.;

  home = {
    packages = with pkgs; [
      nodejs
      yarn
      pnpm
    ];

    file = {
      ".npmrc" = {
        text = ''
          prefix=${homeDirectory}/.npm
          registry=https://mirrors.cloud.tencent.com/npm/
          update-notifier=false
        '';
      };

      ".config/pnpm/config.yaml" = {
        text = ''
          updateNotifier: false
        '';
      };
    };

    sessionPath = [
      "${homeDirectory}/.npm/bin"
      "${homeDirectory}/.local/share/pnpm/bin"
    ];
  };
}
