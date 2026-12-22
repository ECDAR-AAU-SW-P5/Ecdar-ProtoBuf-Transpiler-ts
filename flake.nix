# Builds the transpiler.
#
#   nix run .#build        # the whole build, writes bin/
#   nix develop            # a shell for working on it, with npm and node
{
  description = "Tools to build Ecdar-ProtoBuf-Transpiler-ts";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { self, nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      # The whole build, for `nix run .#build` from any directory of the repository.
      # Each step runs in the dev shell below, which has the tools.
      packages.x86_64-linux.build = pkgs.writeShellApplication {
        name = "build";
        text = ''
          develop() { nix --extra-experimental-features "nix-command flakes" develop path:${self} --command "$@"; }
          root=$(git rev-parse --show-toplevel)
          cd "$root"

          echo "== 1/2 Dependencies"
          develop npm install --ignore-scripts --no-package-lock

          echo "== 2/2 Transpiler"
          develop npx tsc

          echo "Built $root/bin/index.js"
        '';
      };

      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = [ pkgs.nodejs_22 ];
      };
    };
}
