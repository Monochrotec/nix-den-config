{ ... }: {
  flake.nixosModules.networking = { ... }: {
    networking = {
      useNetworkd = true;
      hostName = "nixos";
      wireless = {
        iwd = {
          enable = true;
          settings = {
            Network = {
              EnableIPv6 = true;
            };
            Settings = {
              AutoConnect = true;
            };
          };
        };
      };
    };
  };
}
