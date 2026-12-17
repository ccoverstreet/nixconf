{ ... }: {
  flake.nixosModules.neoasusConfiguration = { pkgs, ... }: {
    networking = {
      hostName = "neoasus";
    };

    imports = [ ./_hardware-configuration.nix ];

    networking.firewall = {
      allowedTCPPorts = [ 80 443 3921 3922 3923 8080 ];
    };

    environment.systemPackages = [
      pkgs.wine
    ];

    services.openssh = {
      enable = true;
      openFirewall = true;
      ports = [ 41269 ];
      settings = {
        PermitRootLogin = "no";
        X11Forwarding = true;
      };
    };
  };
}
