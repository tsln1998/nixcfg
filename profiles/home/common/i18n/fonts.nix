{ lib, pkgs, ... }:
let
  inherit (pkgs.stdenv.hostPlatform) isDarwin;
in
{
  fonts.fontconfig = {
    enable = true;
    antialiasing = true;
    hinting = "full";
    subpixelRendering = "rgb";

    defaultFonts = {
      monospace = lib.mkDefault [ (if isDarwin then "Menlo" else "CaskaydiaCove Nerd Font") ];
      serif = lib.mkDefault [ (if isDarwin then "Times New Roman" else "CaskaydiaCove Nerd Font") ];
      sansSerif = lib.mkDefault [ (if isDarwin then "Helvetica Neue" else "CaskaydiaCove Nerd Font") ];
      emoji = lib.mkDefault [ (if isDarwin then "Apple Color Emoji" else "Noto Color Emoji") ];
    };
  };
}
