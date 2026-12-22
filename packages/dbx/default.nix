{
  lib,
  stdenv,
  stdenvNoCC,
  fetchurl,
  autoPatchelfHook,
  dpkg,
  wrapGAppsHook3,
  desktop-file-utils,
  dbus,
  fontconfig,
  glib-networking,
  gtk3,
  libayatana-appindicator,
  libsoup_3,
  wayland,
  webkitgtk_4_1,
}:
let
  pname = "dbx";
  inherit (builtins.fromJSON (builtins.readFile ./update.json)) version platforms;
  inherit (stdenvNoCC.hostPlatform) system;
in
stdenvNoCC.mkDerivation {
  inherit pname version;

  src = fetchurl (platforms.${system} or (throw "Unsupported system: ${system}"));
  dontBuild = true;
  dontStrip = true;

  nativeBuildInputs = [
    autoPatchelfHook
    dpkg
    wrapGAppsHook3
  ];

  buildInputs = [
    dbus
    fontconfig
    glib-networking
    gtk3
    libsoup_3
    stdenv.cc.cc.lib
    wayland
    webkitgtk_4_1
  ];

  runtimeDependencies = [ libayatana-appindicator ];

  installPhase = ''
    runHook preInstall

    install -Dm755 usr/bin/dbx "$out/bin/dbx"
    cp -R usr/share "$out/"

    substituteInPlace "$out/share/applications/DBX.desktop" \
      --replace-fail "Exec=dbx" "Exec=$out/bin/dbx"

    runHook postInstall
  '';

  nativeInstallCheckInputs = [ desktop-file-utils ];
  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    test -x "$out/bin/dbx"
    test -s "$out/share/icons/hicolor/128x128/apps/dbx.png"
    desktop-file-validate "$out/share/applications/DBX.desktop"

    runHook postInstallCheck
  '';

  meta = {
    description = "Desktop database client for SQL and NoSQL databases";
    homepage = "https://github.com/t8y2/dbx";
    changelog = "https://github.com/t8y2/dbx/releases/tag/v${version}";
    license = lib.licenses.asl20;
    mainProgram = pname;
    platforms = builtins.attrNames platforms;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
