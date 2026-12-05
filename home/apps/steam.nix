{
  config,
  lib,
  pkgs,
  ...
}:
{
  options = {
    apps.steam.enable = lib.mkEnableOption "Steam";
  };

  config = lib.mkIf config.apps.steam.enable {
    home.packages = with pkgs; [
      (pkgs.steam.override {
        extraLibraries = pkgs: [
          pkgs.libxt
        ];
      }).run
      mangohud
      protonup-ng
      (pkgs.writeShellScriptBin "evereste-install.sh" ''
        ${pkgs.pipx}/bin/pipx install mons
        ${config.home.homeDirectory}/.local/bin/mons add main '${config.home.homeDirectory}/.local/share/Steam/steamapps/common/Celeste'
        ${pkgs.steam-run}/bin/steam-run ${config.home.homeDirectory}/.local/bin/mons install main stable
      '')
      everest-mons
      lunar-client
      prismlauncher
      waywall
    ];

    home.sessionVariables = {
      STEAM_EXTRA_COMPAT_TOOLS_PATHS = "${config.home.homeDirectory}/.steam/root/compatibilitytools.d";
    };

    xdg.configFile."waywall".source = ./waywall;

    home.persistence."/persist" = {
      directories = [
        {
          directory = ".local/share/Steam";
        }
        {
          directory = ".local/share/Celeste";
        }
        {
          directory = ".factorio";
        }
        {
          directory = ".local/share/PrismLauncher";
        }
        {
          directory = ".local/share/HotlineMiami";
        }
        {
          directory = ".lunarclient";
        }
        {
          directory = ".minecraft";
        }
        {
          directory = ".config/unity3d";
        }
      ];
    };
  };
}
