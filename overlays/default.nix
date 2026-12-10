{ inputs, ... }:

final: prev: {
  nix = inputs.nix.packages."${prev.stdenv.hostPlatform.system}".default;
  fast-nix-gc = prev.callPackage ./fast-nix-gc.nix { };
  opencode-config = prev.callPackage ./opencode-config.nix { };
  maki = prev.callPackage ./maki.nix { };
  maki-config = prev.callPackage ./maki-config.nix { };
  pi-agent-settings = prev.callPackage ./pi-agent-settings.nix { };
  pi-agent-mcp = prev.callPackage ./pi-agent-mcp.nix { };
  rfv = prev.writeShellScriptBin "rfv" (
    builtins.readFile (
      prev.replaceVars ./rfv {
        rg = prev.lib.getExe prev.ripgrep;
        fzf = prev.lib.getExe prev.fzf;
        hx = prev.lib.getExe prev.helix;
        bat = prev.lib.getExe prev.bat;
      }
    )
  );
}
