{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.onlyoffice = moduleWithSystem (
    {
      pkgs,
      self',
      inputs',
      ...
    }:
    { config, ... }: {
      config = {
        environment.systemPackages = [
          pkgs.onlyoffice-desktopeditors
        ];
      };

    }
  );
}
