{ inputs, ... }: {

  perSystem = { system, ... }: {
    _module.args.unfreePkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
  };

  flake.nixosModules.nix = { pkgs, ... }: {
    nix = {
      gc = {
        automatic = true;
      };
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
      };
    };

    environment.systemPackages = [
      pkgs.nixfmt
      pkgs.nix-update
    ];

    nixpkgs = {
      config = {
        allowUnfree = true;
      };
    };
  };
}
