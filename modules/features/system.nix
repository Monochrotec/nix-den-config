{ ... }: {
  flake.nixosModules.system = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      helix
    ];

    imports = [
      /etc/nixos/hardware-configuration.nix
    ];
  };
}
