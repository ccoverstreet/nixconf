{
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.jarmuz-utils = moduleWithSystem (
    {
      pkgs,
      inputs',
      ...
    }:
    { ... }:
    {
      environment.systemPackages = [
        inputs'.jarmuz-utils.packages.default
      ];
    }
  );
}
