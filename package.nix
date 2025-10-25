{
  stdenvNoCC,
  vhs,
  bash,
  writableTmpDirAsHomeHook,
  ...
}:
stdenvNoCC.mkDerivation {
  pname = "vhs-nixpkgs-mvre";
  version = "0-unstable-2025-10-25.gif";

  src = ./.;

  nativeBuildInputs = [
    writableTmpDirAsHomeHook

    bash
    vhs
  ];

  buildPhase = ''
    runHook preBuild

    vhs -o $out < ./mvre.tape

    runHook postBuild
  '';
}
