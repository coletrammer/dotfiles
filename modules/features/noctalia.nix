{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      packages.noctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
        inherit pkgs;

        settings = {
          theme = {
            mode = "dark";
            source = "builtin";
            builtin = "Catppuccin";
          };

          bar = {
            order = [ "default" ];
            default = {
              position = "left";
              background_opacity = 0.93;
              radius = 12;
              margin_edge = 4;
              margin_ends = 4;
              border_width = 0.0;
              shadow = true;
              capsule = true;
              font_family = "JetBrainsMono Nerd Font";
              start = [
                "launcher"
                "clock"
                "system-monitor"
                "active-window"
                "media"
              ];
              center = [
                "workspaces"
              ];
              end = [
                "tray"
                "notifications"
                "battery"
                "volume"
                "brightness"
                "control-center"
              ];
            };
          };

          widget = {
            clock = {
              format = "{:%H:%M}";
            };
            workspaces = {
              hide_unoccupied = false;
            };
          };

          wallpaper = {
            enabled = true;
            directory = "/home/colet/Pictures";
            recursive = true;
            default.path = "/home/colet/Pictures/i1.png";
          };

          location = {
            name = "Portland, Oregon";
            use_fahrenheit = true;
            use_12hour_format = false;
          };

          night_light = {
            enabled = true;
            auto_schedule = true;
            night_temp = 4000;
            day_temp = 6500;
          };

          dock.enabled = false;

          notifications = {
            enabled = true;
            location = "top_right";
          };

          osd = {
            enabled = true;
            location = "top_right";
            auto_hide_ms = 2000;
          };
        };
      };
    };
}
