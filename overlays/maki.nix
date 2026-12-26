{
  lib,
  rustPlatform,
  fetchFromGitHub,
  cmake,
  pkg-config,
  perl,
  python3,
  aws-lc,
  openssl,
  zstd,
  versionCheckHook,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "maki";
  version = "0.8.2";

  src = fetchFromGitHub {
    owner = "tontinton";
    repo = "maki";
    tag = "v${finalAttrs.version}";
    hash = "sha256-59EwRvtncYWp6+Nrx8SmRIeQkObythKeyNqMwZQ1Evs=";
  };

  cargoHash = "sha256-+xSCB/E2GU1NodPmS6bwlKT2a3fuyubAoYMAqV4SsEI=";

  nativeBuildInputs = [
    cmake
    pkg-config
    perl
    python3
  ];

  buildInputs = [
    aws-lc
    openssl
    zstd
  ];

  dontUseCmakeConfigure = true;

  env = {
    OPENSSL_NO_VENDOR = "1";
    MAKI_DISABLE_UPDATE = "1";
  };

  dontCargoCheck = true;

  doInstallCheck = true;

  nativeInstallCheckInputs = [ versionCheckHook ];

  meta.mainProgram = "maki";
})
