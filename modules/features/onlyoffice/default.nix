{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.onlyoffice = { pkgs, ... }: {
    nixpkgs.config.allowUnfreePackages = [
      "firefox-esr-140-bin-unwrapped"
      "firefox-esr-140-bin-unwrapped-140.17.0esr"
    ];

    nixpkgs.config.permittedInsecurePackages = [
      "firefox-esr-140-bin-unwrapped-140.17.0esr"
    ];

    environment.systemPackages = with pkgs; [
      onlyoffice-desktopeditors
      zotero
    ];

  };
}
