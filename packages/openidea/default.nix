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
  glib-networking,
  gst_all_1,
  gtk3,
  libayatana-appindicator,
  libsoup_3,
  wayland,
  webkitgtk_4_1,
}:
let
  pname = "openidea";
  inherit (builtins.fromJSON (builtins.readFile ./update.json)) version platforms;
  inherit (stdenvNoCC.hostPlatform) system isDarwin isLinux;
in
stdenvNoCC.mkDerivation (
  {
    inherit pname version;

    src = fetchurl (platforms.${system} or (throw "Unsupported system: ${system}"));
    dontBuild = true;

    # The version check runs the installed CLI, so the builder must support the target binary.
    doInstallCheck = stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform;
    installCheckPhase = ''
      runHook preInstallCheck

      "$out/bin/openidea" --version | grep -Fx "OpenIDEA ${version}"
      ${lib.optionalString isLinux ''
        desktop-file-validate "$out/share/applications/OpenIDEA.desktop"
      ''}

      runHook postInstallCheck
    '';

    meta = {
      description = "Open-source IDE inspired by IntelliJ IDEA";
      homepage = "https://github.com/l0ng-ai/openidea";
      changelog = "https://github.com/l0ng-ai/openidea/releases/tag/v${version}";
      license = lib.licenses.asl20;
      mainProgram = pname;
      platforms = builtins.attrNames platforms;
      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    };
  }
  // lib.optionalAttrs isDarwin {
    # Keep the signed .app bundle intact, including its original executable paths.
    sourceRoot = ".";
    dontFixup = true;

    installPhase = ''
      runHook preInstall

      # Prepare the application and CLI directories.
      mkdir -p "$out/Applications" "$out/bin"

      # Install the complete macOS app bundle.
      cp -R OpenIDEA.app "$out/Applications/"

      # Link the bundled launcher, which locates the app and passes --cli.
      ln -s "$out/Applications/OpenIDEA.app/Contents/Resources/bin/openidea" "$out/bin/openidea"

      runHook postInstall
    '';
  }
  // lib.optionalAttrs isLinux {
    # autoPatchelfHook patches both the IDE and the GStreamer plugin from the .deb.
    nativeBuildInputs = [
      autoPatchelfHook
      dpkg
      wrapGAppsHook3
    ];

    buildInputs = [
      dbus
      glib-networking
      gst_all_1.gstreamer
      gst_all_1.gst-plugins-base
      gtk3
      libsoup_3
      stdenv.cc.cc.lib
      wayland
      webkitgtk_4_1
    ];

    # Add the dynamically loaded tray library to the executable's RPATH.
    runtimeDependencies = [ libayatana-appindicator ];
    nativeInstallCheckInputs = [ desktop-file-utils ];
    dontStrip = true;

    installPhase = ''
      runHook preInstall

      # Copy the GStreamer plugin, icons and desktop entry.
      mkdir -p "$out"
      cp -R usr/lib usr/share "$out/"

      # Reserve bin/openidea for the CLI wrapper created in postFixup.
      install -Dm755 usr/bin/openidea "$out/libexec/openidea"

      # Point both Exec entries at the GUI so --new-window bypasses the CLI parser.
      substituteInPlace "$out/share/applications/OpenIDEA.desktop" \
        --replace-fail "Exec=openidea" "Exec=$out/libexec/openidea"

      runHook postInstall
    '';

    # Tauri ships its asset plugin in an app-specific directory outside GStreamer's search path.
    preFixup = ''
      gappsWrapperArgs+=(--prefix GST_PLUGIN_PATH_1_0 : "$out/lib/OpenIDEA/gstreamer-1.0")
    '';

    # Create the CLI after wrapGAppsHook3 has configured the GTK environment for the GUI.
    postFixup = ''
      makeWrapper "$out/libexec/openidea" "$out/bin/openidea" --add-flags --cli
    '';
  }
)
