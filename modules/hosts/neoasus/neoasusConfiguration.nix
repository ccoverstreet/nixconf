{ ... }: {
  flake.nixosModules.neoasusConfiguration = { pkgs, ... }: {
    networking = {
      hostName = "neoasus";
    };

    imports = [
      ./_hardware-configuration.nix
      { nixpkgs.config.allowUnfree = true; }
    ];

    networking.networkmanager.enable = true;

    networking.firewall = {
      allowedTCPPorts = [ 8080 ];
    };

    environment.systemPackages = with pkgs; [
      wine
    ];

    hardware.graphics = {
      enable = true;
      extraPackages = [ pkgs.intel-media-driver ];
    };

    hardware.nvidia.modesetting.enable = true;

    services.openssh = {
      enable = true;
      openFirewall = true;
      ports = [ 41269 ];
      settings = {
        PasswordAuthentication = false;
        PermitRootLogin = "no";
        X11Forwarding = true;
      };
    };

    services.tlp = {
      enable = true;
      settings = {
        STOP_CHARGE_THRESH_BAT0 = 80;
      };
    };

    services.tlp.pd = {
      enable = true;
    };
  };
}
