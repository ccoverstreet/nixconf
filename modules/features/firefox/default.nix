{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.firefox = moduleWithSystem (
    {
      pkgs,
      self',
      inputs',
      ...
    }:
    { config, ... }: {
      config = {
        programs.firefox = {
          enable = true;
          #package = pkgs.firefox-esr;

          preferences = {
            "sidebar.revamp" = true;
            "sidebar.verticalTabs" = true;
          };

          policies = {
            ExtensionSettings = {
              "rofitabs@jarmuz.com" = {
                install_url = "https://addons.mozilla.org/en-US/firefox/addon/rofitabs/";
                install_mode = "force_installed";
              };
            };
          };
        };
      };
    }
  );
}
