{
  description = "Nix flake config for server";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:denful/import-tree";
    wrappers.url = "github:BirdeeHub/nix-wrapper-modules";

    rofitabs.url = "github:ccoverstreet/rofitabs";
    rofitabs.inputs.nixpkgs.follows = "nixpkgs";

    tmuxselector.url = "github:ccoverstreet/tmuxselector";
    tmuxselector.inputs.nixpkgs.follows = "nixpkgs";

    kanshicommit.url = "github:ccoverstreet/kanshi-commit";
    kanshicommit.inputs.nixpkgs.follows = "nixpkgs";

    copyparty.url = "github:9001/copyparty";
    copyparty.inputs.nixpkgs.follows = "nixpkgs";

    dioptas.url = "github:ccoverstreet/Dioptas-Nix/0.15.0";
    dioptas.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
