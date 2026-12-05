{
  config,
  lib,
  pkgs,
  ...
}:
{
  options = {
    apps.gearlever.enable = lib.mkEnableOption "gearlever" // {
      default = config.apps.enable;
    };
  };

  config = lib.mkIf config.apps.gearlever.enable {
    services.flatpak.packages = [ "it.mijorus.gearlever" ];

    home.packages = [
      (pkgs.writeShellScriptBin "gearlever" ''flatpak run it.mijorus.gearlever "$@"'')
    ];

    home.persistence."/persist" = {
      directories = [
        {
          directory = "AppImages";
        }
        {
          directory = ".local/share/Cogfly";
        }
      ];
    };
  };
}
