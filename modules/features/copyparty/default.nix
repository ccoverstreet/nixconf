{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.copyparty = moduleWithSystem (
    {
      pkgs,
      self',
      inputs',
      config,
      ...
    }:
    {
      config = {
        environment.systemPackages = [
          pkgs.copyparty
        ];

        networking.firewall = {
          allowedTCPPorts = [
            80
            443
            3921
            3922
            3923
          ];
        };
      };
    }
  );
}
