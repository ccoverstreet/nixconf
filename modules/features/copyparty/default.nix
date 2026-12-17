{
  inputs,
  moduleWithSystem,
  ...:
}:
{
  flake.nixosModules.copyparty = moduleWithSystem (
    {
      pkgs,
      self',
      inputs',
      ...
    }:
    { config, ... } {
      environment.systemPackages = [
        inputs'.copyparty.packages.default
      ];

      networking.firewall = {
        allowedTCPPorts = [ 80 443 3921 3922 3923 ]
      }
    }
  );
}
