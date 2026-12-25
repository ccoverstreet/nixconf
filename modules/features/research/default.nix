{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.research = moduleWithSystem (
    {
      inputs',
      pkgs,
      ...
    }:
    { config, ... }: {
      config = {
        environment.systemPackages = [
          inputs'.dioptas.packages.default
          inputs'.pdfgui.packages.default
          inputs'.gsasII.packages.default
          inputs'.vesta.packages.default
          inputs'.rcis.packages.default
          inputs'.shannon-radii.packages.default
          inputs'.ccosrimutil.packages.default
          inputs'.pyrmcmon.packages.default
          inputs'.rmcprofile.packages.default
        ];
      };
    }
  );
}
