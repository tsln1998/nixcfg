{
  lib,
  stdenv,
  stdenvNoCC,
  fetchurl,
  undmg,
  patchelf,
  wrapGAppsHook4,
  desktop-file-utils,
  gtk4,
  glib,
  pango,
  cairo,
}:
let
  pname = "govault";
  inherit (builtins.fromJSON (builtins.readFile ./update.json)) version platforms;
  inherit (stdenvNoCC.hostPlatform) system;
in
stdenvNoCC.mkDerivation (
  {
    inherit pname version;

    src = fetchurl (platforms.${system} or (throw "Unsupported system: ${system}"));

    sourceRoot = ".";
    dontBuild = true;

    meta = {
      description = "Native desktop client for Vaultwarden and Bitwarden-compatible servers";
      homepage = "https://github.com/txchen/govault";
      changelog = "https://github.com/txchen/govault/releases/tag/v${version}";
      license = lib.licenses.mit;
      mainProgram = pname;
      platforms = builtins.attrNames platforms;
      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    };
  }
  // lib.optionalAttrs stdenvNoCC.hostPlatform.isDarwin {
    nativeBuildInputs = [ undmg ];

    dontFixup = true;

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/Applications" "$out/bin"
      cp -R GoVault.app "$out/Applications/"
      ln -s "$out/Applications/GoVault.app/Contents/MacOS/GoVault" "$out/bin/govault"
      ln -s "$out/Applications/GoVault.app/Contents/MacOS/gv" "$out/bin/gv"

      runHook postInstall
    '';
  }
  // lib.optionalAttrs stdenvNoCC.hostPlatform.isLinux {
    nativeBuildInputs = [
      patchelf
      wrapGAppsHook4
    ];

    buildInputs = [ gtk4 ];

    nativeInstallCheckInputs = [ desktop-file-utils ];

    dontWrapGApps = true;
    doInstallCheck = true;

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/bin"
      cp -R opt "$out/"
      cp -R usr/share "$out/"
      ln -s "$out/opt/govault/GoVault" "$out/bin/govault"
      ln -s "$out/opt/govault/gv" "$out/bin/gv"

      substituteInPlace "$out/share/applications/dev.txchen.govault.desktop" \
        --replace-fail /opt/govault/GoVault "$out/bin/govault"

      runHook postInstall
    '';

    preFixup = ''
      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} "$out/opt/govault/GoVault"
    '';

    postFixup = ''
      gappsWrapperArgs+=(
        --prefix LD_LIBRARY_PATH : ${
          lib.makeLibraryPath [
            gtk4
            glib
            pango
            cairo
          ]
        }
      )
      wrapGApp "$out/opt/govault/GoVault"
    '';

    installCheckPhase = ''
      runHook preInstallCheck

      desktop-file-validate "$out/share/applications/dev.txchen.govault.desktop"

      runHook postInstallCheck
    '';
  }
)
