{ config, lib, ... }:
{
  options = {
    flatpak.enable = lib.mkEnableOption "flatpak";
  };

  config = lib.mkIf config.flatpak.enable {
    services.flatpak = {
      enable = true;
    };

    environment.persistence."/persist/system" = {
      hideMounts = true;
      directories = [ "/var/lib/flatpak" ];
    };
  };
}
