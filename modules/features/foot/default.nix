{
  inputs,
  moduleWithSystem,
  ...
}:
{

  flake.nixosModules.foot = moduleWithSystem (
    {
      self',
      ...
    }:
    {
      environment.systemPackages = [
        self'.packages.foot
      ];
    }
  );

  perSystem =
    {
      pkgs,
      lib,
      self',
      inputs',
      ...
    }:
    {
      packages.foot =
        let
          iniFormat = pkgs.formats.ini { };

          foot-conf = iniFormat.generate "foot.ini" {
            main = {
              font = "monospace:size=12";
              shell = "fish -C \"tmuxselector\"";
              initial-window-mode = "maximized";
            };
          };
        in
        inputs.wrappers.lib.wrapPackage (
          { ... }: {
            inherit pkgs;
            package = pkgs.foot;
            runtimePkgs = [
              inputs'.tmuxselector.packages.default
            ];

            flags = {
              "-c" = foot-conf;
            };
          }
        );
    };
  # TODO: Figure out this wrapper thing, otherwise just focus on nixos only
  # I think I got it working now. Requires -c flag to pass config.

  #	flake.nixosModules.foot = moduleWithSystem({
  #		pkgs,
  #		self',
  #		inputs',
  #		...
  #	}: {config, ...}: {
  #		config = {
  #			programs.foot = {
  #				enable = true;
  #				settings.main = {
  #					font = "monospace:size=12";
  #					shell = "fish -C \"tmuxselector\"";
  #					initial-window-mode = "maximized";
  #				};
  #			};
  #		};
  #
  #	});
}
