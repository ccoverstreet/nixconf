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
          inputs'.amorph.packages.install
          inputs'.ccosrimutil.packages.default
          inputs'.dioptas.packages.default
          inputs'.gsasII.packages.default
          inputs'.pdfgui.packages.default
          inputs'.pyrmcmon.packages.default
          inputs'.rcis.packages.default
          inputs'.rmcprofile.packages.default
          inputs'.shannon-radii.packages.default
          inputs'.vesta.packages.default
        ];
      };
    }
  );
}
