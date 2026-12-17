{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.fish = moduleWithSystem (
    { pkgs, self', ... }: {
      nixpkgs.overlays = [
        (final: prev: { fish = self'.packages.fish; })
      ];

      programs.fish = {
        enable = true;
      };
    }
  );

  perSystem = { pkgs, ... }: {
    packages.fish = inputs.wrappers.wrappers.fish.wrap {
      inherit pkgs;

      configFile.path = ./config.fish;
    };
  };
}
