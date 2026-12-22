{
  description = "Development tools and checks for the engineering standards";
  inputs.nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.xz";

  outputs =
    { nixpkgs, ... }:
    let
      forPkgs =
        f:
        nixpkgs.lib.genAttrs [
          "x86_64-linux"
          "aarch64-linux"
          "x86_64-darwin"
          "aarch64-darwin"
        ] (system: f nixpkgs.legacyPackages.${system});

      tools =
        pkgs: with pkgs; [
          deadnix
          markdownlint-cli2
          nixfmt
          pre-commit
          yamllint
        ];
    in
    {
      devShells = forPkgs (pkgs: {
        default = pkgs.mkShellNoCC { packages = tools pkgs; };
      });

      checks = forPkgs (pkgs: {
        style = pkgs.runCommand "engineering-standards-style" { nativeBuildInputs = tools pkgs; } ''
          cd ${./.}
          markdownlint-cli2 '**/*.md'
          nixfmt --check flake.nix
          deadnix --fail flake.nix
          yamllint --strict .markdownlint.yaml .pre-commit-config.yaml
          PRE_COMMIT_HOME="$TMPDIR/pre-commit" pre-commit validate-config
          touch "$out"
        '';
      });
    };
}
