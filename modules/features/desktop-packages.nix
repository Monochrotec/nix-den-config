{ ... }: {
  flake.nixosModules.desktopPackages = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      helix
    ];

    imports = [
      /etc/nixos/hardware-configuration.nix
    ];
  };
}
