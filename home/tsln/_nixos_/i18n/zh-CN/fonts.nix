{ pkgs, ... }:
{
  fonts.fontconfig = {
    enable = true;
    antialiasing = true;
    hinting = "full";
    subpixelRendering = "rgb";
    defaultFonts = {
      serif = [
        "Noto Serif Mono CJK SC"
        "Noto Serif Mono CJK TC"
        "Noto Serif Mono CJK JP"
        "Noto Serif Mono CJK KR"
      ];
      sansSerif = [
        "Noto Sans Mono CJK SC"
        "Noto Sans Mono CJK TC"
        "Noto Sans Mono CJK JP"
        "Noto Sans Mono CJK KR"
      ];
      monospace = [
        "Monaspace Neon"
        "Monaspace Neon NF"
      ];
      emoji = [
        "Noto Color Emoji"
      ];
    };
  };

  home.packages = with pkgs; [
    monaspace
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    nerd-fonts.monaspace
  ];
}
