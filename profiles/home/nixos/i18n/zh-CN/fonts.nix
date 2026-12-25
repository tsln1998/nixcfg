{ pkgs, ... }:
{
  home.packages =
    with pkgs;
    with nerd-fonts;
    with cjk-fonts;
    [
      caskaydia-cove
      wenyuan-rounded-sc
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
    ];

  fonts.fontconfig.defaultFonts = {
    serif = [
      "WenYuan Rounded SC"
      "Noto Serif CJK SC"
      "Noto Serif CJK TC"
      "Noto Serif CJK JP"
      "Noto Serif CJK KR"
    ];
    sansSerif = [
      "WenYuan Rounded SC"
      "Noto Sans CJK SC"
      "Noto Sans CJK TC"
      "Noto Sans CJK JP"
      "Noto Sans CJK KR"
    ];
  };
}
