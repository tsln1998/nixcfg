# Konsole stores toolbar visibility in ~/.local/state/konsolestaterc.
#
# Nix cannot manage this file format directly, so we hide the toolbars with a command-line flag.
#
_: final: prev: {
  kdePackages = prev.kdePackages.overrideScope (
    _: kdePrev: {
      konsole = final.symlinkJoin {
        inherit (kdePrev.konsole) name meta;
        paths = [ kdePrev.konsole ];
        nativeBuildInputs = [ final.makeWrapper ];
        postBuild = ''
          wrapProgram "$out/bin/konsole" --add-flags --hide-toolbars
        '';
      };
    }
  );
}
