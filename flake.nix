{
  description = "queen-glimmer";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          zed = pkgs.writeShellScriptBin "zed" ''
            exec ${pkgs.zed-editor}/bin/zeditor "$@"
          '';
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              gleam
              beamPackages.erlang
              rebar3
              zed
            ];
          };
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
