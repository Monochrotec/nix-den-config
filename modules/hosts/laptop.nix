{ self, inputs, ... }: {
  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      bootloader
      desktopPackages
      disableNvidia
      networking
      users
    ];
  };
}
