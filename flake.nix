# Shell for building the transpiler:
#
#   nix develop
#   npm install --ignore-scripts && npx tsc        # writes bin/
{
  description = "Tools to build Ecdar-ProtoBuf-Transpiler-ts";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = [ pkgs.nodejs_22 ];
      };
    };
}
