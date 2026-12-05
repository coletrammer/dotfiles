{
  config,
  lib,
  pkgs,
  ...
}:
{
  options = {
    desktop.warp.enable = lib.mkEnableOption "Cloudflare Warp" // {
      default = config.desktop.enable;
    };
  };

  config = lib.mkIf config.desktop.warp.enable {
    home.packages = with pkgs; [ cloudflare-warp ];

    systemd.user.services.warp-taskbar = {
      Unit = {
        Description = "Cloudflare Warp taskbar";
        After = [ "graphical-session.target" ];
        PartOf = [ "graphical-session.target" ];
      };

      Service = {
        ExecStart = "${pkgs.cloudflare-warp}/bin/warp-taskbar";
        Restart = "on-failure";
      };

      Install.WantedBy = [ "graphical-session.target" ];
    };

    home.persistence."/persist" = {
      directories = [ ".local/share/warp" ];
    };
  };
}
