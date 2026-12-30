{
  self,
  inputs,
  ...
}:
{
  flake.nixosConfigurations.neoasus = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = with self.nixosModules; [
      core
      nix

      neoasusConfiguration
      fcitx5

      git
      fish
      tmux
      nvim
      foot

      sway
      waybar
      rofitabs
      jarmuz-utils

      firefox
      onlyoffice
      media
      copyparty
      research
      thunderbird
    ];
  };
}
