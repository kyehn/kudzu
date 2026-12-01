{
  buildGoModule,
  fetchFromGitHub,
  versionCheckHook,
}:

buildGoModule (finalAttrs: {
  pname = "opencode2api";
  version = "1.5.2-unstable-2026-11-29";

  src = fetchFromGitHub {
    owner = "jasonxu114514";
    repo = "opencode2api";
    rev = "fc7744a50945244c4bb0e0946c5154d1ced801b1";
    hash = "sha256-opu8VX7rND3SWyo4cNZnGdlI0OBvEnfICtC4ONlGkfA=";
  };

  vendorHash = "sha256-aUaU0T9WF/6jMnrujCyVy2ElH5rm/rHhPS0vD1/pKL8=";

  subPackages = [ "cmd/opencode2api" ];

  env.CGO_ENABLED = "0";

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${finalAttrs.version}"
  ];

  meta.mainProgram = "opencode2api";
})
