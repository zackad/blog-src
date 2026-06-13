{
  description = "A development environment with Hugo, Node.js, and Yarn";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      # Supported systems for the development environment
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      # Helper function to generate an attrset for each system
      forAllSystems = f: nixpkgs.lib.genAttrs supportedSystems (system: f system);
    in
    {
      devShells = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = pkgs.mkShell {
            # Packages to install in the environment
            buildInputs = with pkgs; [
              hugo
              nodejs
              yarn
            ];

            # Shell aliases and environment setup
            shellHook = ''
              echo "Development environment loaded!"
              echo "Available tools:"
              echo "Hugo: $(hugo version)"
              echo "Node: $(node --version)"
              echo "Yarn: $(yarn --version)"
            '';
          };
        }
      );
    };
}
