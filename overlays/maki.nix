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
  version = "0.8.0";

  src = fetchFromGitHub {
    owner = "tontinton";
    repo = "maki";
    tag = "v${finalAttrs.version}";
    hash = "sha256-pW+3MN25u4POYoRs+xn5ntluqVm4rMExpHZtnQ74qu8=";
  };

  cargoHash = "sha256-GOBb9GM3qN0TdIKrj4cMLL2v9Te+uL0gm1Osmbmq8c4=";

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
