{
  description = "My website";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in {
        devShells.default = pkgs.mkShell {
          name = "website";

          packages = with pkgs; [
            vscode-langservers-extracted
            typescript-language-server
            just
            sshpass
            python3
          ];
        };
      }
    );
}
