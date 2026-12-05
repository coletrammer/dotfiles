{ config, lib, ... }:
{
  options = {
    apps.firefox.enable = lib.mkEnableOption "Firefox" // {
      default = config.apps.enable;
    };
  };

  config = lib.mkIf config.apps.firefox.enable {
    programs.firefox = {
      enable = true;
      configPath = "${config.xdg.configHome}/mozilla/firefox";
    };

    home.sessionVariables = {
      BROWSER = "firefox";
    };

    home.persistence."/persist" = {
      directories = [
        {
          directory = ".config/mozilla/extensions";
        }
        {
          directory = ".config/mozilla/firefox";
        }
      ];
    };
  };
}
