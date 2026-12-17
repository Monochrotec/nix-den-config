{ ... }: {
  flake.nixosModules.users = { pkgs, ... }: {
    users.users = {
      "parsa" = {
        isNormalUser = true;
        initialPassword = "password";
        description = "Parsa Mokhtari";
        extraGroups = [
          "networkmanager"
          "libvirtd"
          "audio"
          "wheel"
        ];
        shell = pkgs.fish;
      };

      "araz" = {
        isNormalUser = true;
        initialPassword = "password";
        description = "eee eeee e eeeeeeeeeee e";
        extraGroups = [
          "networkmanager"
          "audio"
          "wheel"
        ];
        shell = pkgs.fish;
      };
    };
  };
}
