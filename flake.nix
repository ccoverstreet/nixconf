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

    jarmuz-utils.url = "github:ccoverstreet/jarmuz-utils";
    jarmuz-utils.inputs.nixpkgs.follows = "nixpkgs";

    # Research Software

    amorph.url = "git+https://github.com/ccoverstreet/AMORPH?submodules=1";
    amorph.inputs.nixpkgs.follows = "nixpkgs";

    ccosrimutil.url = "github:ccoverstreet/CCOSRIMUtil";
    ccosrimutil.inputs.nixpkgs.follows = "nixpkgs";

    dioptas.url = "github:ccoverstreet/Dioptas-Nix/0.15.0";
    dioptas.inputs.nixpkgs.follows = "nixpkgs";

    gsasII.url = "github:ccoverstreet/GSAS-II-Nix";
    gsasII.inputs.nixpkgs.follows = "nixpkgs";

    pdfgui.url = "github:ccoverstreet/PDFgui-Nix/v3.1.0";
    pdfgui.inputs.nixpkgs.follows = "nixpkgs";

    pyrmcmon.url = "github:ccoverstreet/PyRMCMon";
    pyrmcmon.inputs.nixpkgs.follows = "nixpkgs";

    rcis.url = "github:ccoverstreet/RCIS";
    rcis.inputs.nixpkgs.follows = "nixpkgs";

    rmcprofile.url = "github:ccoverstreet/RMCProfile-Nix";
    rmcprofile.inputs.nixpkgs.follows = "nixpkgs";

    shannon-radii.url = "github:ccoverstreet/Shannon-Ionic-Radii-Compiled";
    shannon-radii.inputs.nixpkgs.follows = "nixpkgs";

    vesta.url = "github:ccoverstreet/VESTA-Nix";
    vesta.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
