{
  lib,
  stdenvNoCC,
  fetchurl,
  installShellFiles,
  installShellCompletions ? stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform,
}:
let
  owner = "openai";
  repo = "codex";
  pname = "codex";

  hashes = builtins.fromJSON (builtins.readFile ./update.json);

  inherit (hashes) version platforms;
  inherit (stdenvNoCC.hostPlatform) system;
in
stdenvNoCC.mkDerivation {
  inherit pname version;

  src = fetchurl (platforms.${system} or (throw "Unsupported system: ${system}"));

  nativeBuildInputs = [
    installShellFiles
  ];

  sourceRoot = ".";
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    mkdir -p "$out"
    cp -a . "$out/"

    runHook postInstall
  '';

  doInstallCheck = stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform;

  installCheckPhase = ''
    runHook preInstallCheck

    # Check package manifest
    test -s "$out/codex-package.json"

    # Check main executable
    "$out/bin/codex" --version
    "$out/bin/codex" --help > /dev/null

    # Check companion executables
    "$out/bin/codex-code-mode-host" --help > /dev/null
    "$out/bin/codex-exec-server" --help > /dev/null

    # Check bundled ripgrep
    "$out/codex-path/rg" --version

    # Check bubblewrap, bundled only on Linux
    ${lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
      "$out/codex-resources/bwrap" --version
    ''}

    runHook postInstallCheck
  '';

  postInstall = lib.optionalString installShellCompletions ''
    installShellCompletion --cmd codex \
      --bash <($out/bin/codex completion bash) \
      --fish <($out/bin/codex completion fish) \
      --zsh <($out/bin/codex completion zsh)
  '';

  meta = with lib; {
    homepage = "https://github.com/${owner}/${repo}";
    changelog = "https://github.com/${owner}/${repo}/releases/tag/rust-v${version}";
    description = "Lightweight coding agent that runs in your terminal";
    maintainers = [ ];
    mainProgram = pname;
    license = licenses.asl20;
    platforms = attrNames platforms;
    sourceProvenance = [ sourceTypes.binaryNativeCode ];
  };
}
