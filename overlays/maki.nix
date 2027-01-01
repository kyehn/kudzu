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
  version = "0.8.3";

  src = fetchFromGitHub {
    owner = "tontinton";
    repo = "maki";
    tag = "v${finalAttrs.version}";
    hash = "sha256-XdIMnGp9QJDPXyKjzxdaKPBIJCWmj2P90MdvjM02knE=";
  };

  cargoHash = "sha256-KBgRS70sL0gACnl8+7+D2+AEVdVbnS9hWTFBWbvl6wQ=";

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
