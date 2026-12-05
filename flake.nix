{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    apple-silicon = {
      url = "github:nix-community/nixos-apple-silicon";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };

    import-tree = {
      url = "github:vic/import-tree";
    };

    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/?ref=latest";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew = {
      url = "github:zhaofengli/nix-homebrew";
    };

    homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };

    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };

    wrapper-modules = {
      url = "github:BirdeeHub/nix-wrapper-modules";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
    };

    flake-root = {
      url = "github:srid/flake-root";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    impermanence = {
      url = "github:nix-community/impermanence";
    };

    di = {
      url = "github:coletrammer/di/aarch64";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dius = {
      url = "github:coletrammer/dius/aarch64";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.di.follows = "di";
    };

    ttx = {
      url = "github:coletrammer/ttx";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.dius.follows = "dius";
    };

    seamless-navigation-nvim = {
      url = "github:coletrammer/seamless-navigation.nvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    live-split-druid = {
      url = "github:AlexKnauth/livesplit-one-druid/dev";
      flake = false;
    };

    obs-livesplit-one = {
      url = "github:ColeTrammer/obs-livesplit-one/master";
      flake = false;
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stickybuf-nvim = {
      url = "github:stevearc/stickybuf.nvim";
      flake = false;
    };

    multicursor-nvim = {
      url = "github:jake-stewart/multicursor.nvim";
      flake = false;
    };

    catppuccin-alacritty = {
      url = "github:catppuccin/alacritty";
      flake = false;
    };

    catppuccin-bat = {
      url = "github:catppuccin/bat";
      flake = false;
    };

    catppuccin-bottom = {
      url = "github:catppuccin/bottom/ed09bd5a5dd78d83acdc8ff5fdec40a6340ed1c2";
      flake = false;
    };

    catppuccin-delta = {
      url = "github:catppuccin/delta";
      flake = false;
    };

    catppuccin-palette = {
      url = "github:catppuccin/palette";
      flake = false;
    };

    catppuccin-ghostty = {
      url = "github:catppuccin/ghostty";
      flake = false;
    };

    catppuccin-tmux = {
      url = "github:catppuccin/tmux/v0.3.0";
      flake = false;
    };

    catppuccin-zathura = {
      url = "github:catppuccin/zathura";
      flake = false;
    };

    catppuccin-zsh-fsh = {
      url = "github:catppuccin/zsh-fsh";
      flake = false;
    };

    pixel-nvim = {
      url = "github:bjarneo/pixel.nvim";
      flake = false;
    };

    lf = {
      url = "github:gokcehan/lf";
      flake = false;
    };

    yazi-flavors = {
      url = "github:yazi-rs/flavors";
      flake = false;
    };

    yazi-plugins = {
      url = "github:yazi-rs/plugins";
      flake = false;
    };
  };

  outputs =
    {
      flake-parts,
      ...
    }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      imports = [
        inputs.treefmt-nix.flakeModule
        darwin/flake-module.nix
        hosts/flake-module.nix
        home/configurations/flake-module.nix
        (inputs.import-tree ./modules)
      ];

      perSystem =
        { config, pkgs, ... }:
        {
          treefmt.config = {
            programs.stylua.enable = true;
            programs.nixfmt.enable = true;
            programs.prettier.enable = true;
            programs.shfmt.enable = true;

            settings.excludes = [
              ".editorconfig"
              "**/*.zsh"
              "LICENSE"
              "flake.lock"
              ".gitignore"
            ];
          };

          devShells.default = pkgs.mkShell {
            packages = [
              config.treefmt.build.wrapper
              pkgs.nodejs
            ]
            ++ builtins.attrValues config.treefmt.build.programs;
          };
        };
    };
}
