{
  buildGoModule,
  fetchFromGitHub,
  versionCheckHook,
}:

buildGoModule (finalAttrs: {
  pname = "opencode2api";
  version = "1.5.2-unstable-2026-12-04";

  src = fetchFromGitHub {
    owner = "jasonxu114514";
    repo = "opencode2api";
    rev = "2e938ef0e3d030ceee7036a4cec8ee44d859d959";
    hash = "sha256-VwQ9CjWeU/JyE2c2hIc6SMbwSKelKqGZHH2ADAlt/BY=";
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
