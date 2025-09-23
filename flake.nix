{
  inputs = {
    nixpkgs = { url = "github:NixOS/nixpkgs/nixpkgs-unstable"; };
    flake-utils = { url = "github:numtide/flake-utils"; };
  };

  outputs = { self, nixpkgs, flake-utils }: 
    flake-utils.lib.eachDefaultSystem (system:
      let
        inherit (nixpkgs.lib) optional;
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShell = pkgs.mkShell {
          buildInputs = [
            pkgs.python312
            pkgs.python312Packages.pip
            pkgs.python312Packages.virtualenv
            pkgs.nodePackages.typescript-language-server
            pkgs.nodePackages.typescript  # often needed as well

            pkgs.python312Packages.pytest
          ] ++ (with pkgs.python312Packages; [epc orjson sexpdata six setuptools paramiko rapidfuzz watchdog packaging]);
        };
      });
}
