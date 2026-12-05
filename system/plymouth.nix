{
  config,
  lib,
  pkgs,
  ...
}:
{
  options = {
    plymouth = {
      enable = lib.mkEnableOption "plymouth" // {
        default = true;
      };

      dpi = lib.mkOption {
        type = lib.types.float;
        default = 1.0;
        description = "Boot DPI";
      };
    };
  };

  config = lib.mkIf config.plymouth.enable {
    boot = {
      plymouth = {
        enable = true;
        theme = "catppuccin-mocha";
        themePackages = [ (pkgs.catppuccin-plymouth.override { variant = "mocha"; }) ];
        extraConfig = ''
          DeviceScale=${builtins.toString config.plymouth.dpi};
        '';
      };
      kernel.sysctl."kernel.printk" = "3 4 1 3";
      kernelParams = [
        "quiet"
        "loglevel=3"
        "rd.systemd.show_status=auto"
        "rd.udev.log_level=3"
      ];
    };

    impermenence.initrdSystemd = true;
  };
}
