{ pkgs, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.packages = [
    pkgs.openssl
  ];

  programs.pkgconfig = {
    enable = true;
    paths = [
      "${pkgs.openssl.dev}/lib/pkgconfig"
    ];
  };
}
