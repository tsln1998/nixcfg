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

  home.packages = [
    pkgs.nodejs
  ];

  home.file = {
    ".npmrc".text = ''
      prefix=${homeDirectory}/.npm
      registry=https://mirrors.cloud.tencent.com/npm/
      update-notifier=false
    '';
  };

  home.sessionPath = [
    "${homeDirectory}/.npm/bin"
  ];
}
