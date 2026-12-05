{ inputs, pkgs, ... }:
{
  programs.nixvim = {
    imports = [ inputs.seamless-navigation-nvim.nixvimModules.default ];

    plugins.seamless-navigation = {
      enable = true;
      package = inputs.seamless-navigation-nvim.packages.${pkgs.stdenv.hostPlatform.system}.default;
    };
  };
}
