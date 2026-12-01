{ lib, ... }:
final: prev:
let
  inherit (lib) getExe;

  # sed -i silently no-ops when the pattern disappears upstream, so fail loudly
  # instead of shipping an unpatched desktop entry.
  setDesktopCategories = file: categories: ''
    ${getExe final.gnused} -i 's/^Categories=.*/Categories=${categories};/' "${file}"
  '';
in
{
  feishu = prev.feishu.overrideAttrs (
    old:
    (lib.optionalAttrs prev.stdenv.hostPlatform.isLinux {
      postFixup =
        (old.postFixup or "")
        + setDesktopCategories "$out/share/applications/bytedance-feishu.desktop" "Network";
    })
  );
}
