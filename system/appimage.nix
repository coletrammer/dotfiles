{ config, lib, ... }:
{
  options = {
    appimage.enable = lib.mkEnableOption "appimage" // {
      default = true;
    };
  };

  config = lib.mkIf config.appimage.enable {
    programs.appimage.enable = true;
  };
}
