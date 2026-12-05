{
  config,
  lib,
  pkgs,
  self,
  ...
}:
let
  noctalia = lib.getExe self.packages.${pkgs.stdenv.hostPlatform.system}.noctalia;
  groupFontSize = toString (config.preferences.font.size_int * 3 / 2);
  groupBarHeight = toString (14 * 3 / 2);
in
{
  options = {
    desktop.hyprland = {
      enable = lib.mkEnableOption "Hyprland" // {
        default = config.desktop.enable;
      };
      defaultScale = lib.mkOption {
        type = lib.types.float;
        default = 1.0;
        description = "Default monitor scale";
      };
    };
  };

  config = lib.mkIf config.desktop.hyprland.enable {
    wayland.windowManager.hyprland = {
      enable = true;
      configType = "lua";
      extraConfig = ''
        local mod = "SUPER"

        -- Monitors
        hl.monitor({
          output = "",
          mode = "preferred",
          position = "auto",
          scale = ${toString config.desktop.hyprland.defaultScale},
        })
        hl.monitor({
          output = "DP-1",
          mode = "3840x2160",
          position = "0x0",
          scale = 1.5,
        })
        hl.monitor({
          output = "DP-3",
          mode = "3840x2160@240",
          position = "2560x0",
          scale = 1.5,
          bitdepth = 10,
        })

        -- Autostart
        hl.on("hyprland.start", function()
          hl.exec_cmd("${noctalia}")
        end)

        -- Core Settings
        hl.config({
          render = {
            cm_auto_hdr = 2,
            new_render_scheduling = true,
          },
          xwayland = {
            force_zero_scaling = true,
          },
          input = {
            kb_layout = "us",
            follow_mouse = 1,
            kb_options = "caps:swapescape",
            numlock_by_default = true,
          },
          dwindle = {
            preserve_split = true,
          },
          misc = {
            disable_splash_rendering = true,
            disable_hyprland_logo = true,
          },
          general = {
            gaps_in = 5,
            gaps_out = 10,
            border_size = 0,
          },
          cursor = {
            hide_on_key_press = true,
          },
          ecosystem = {
            no_update_news = true,
            no_donation_nag = true,
          },
          decoration = {
            rounding = 10,
            shadow = {
              enabled = true,
              range = 4,
              render_power = 3,
              color = "rgba(1a1a1aee)",
            },
            blur = {
              enabled = true,
              size = 3,
              passes = 2,
              vibrancy = 0.1696,
            },
          },
          group = {
            groupbar = {
              font_family = "${config.preferences.font.name}",
              font_size = ${groupFontSize},
              height = ${groupBarHeight},
            },
          },
          animations = {
            enabled = true,
          },
        })

        -- Animations & Curves
        hl.curve("myBezier", {
          type = "bezier",
          points = { { 0.05, 0.9 }, { 0.1, 1.05 } },
        })
        hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "myBezier" })
        hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "default", style = "popin 80%" })
        hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
        hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
        hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
        hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })

        -- Keybindings
        hl.bind(mod .. " + Return", hl.dsp.exec_cmd("${config.preferences.terminal}"))
        hl.bind(mod .. " + D", hl.dsp.exec_cmd("${noctalia} msg panel-toggle launcher"))
        hl.bind(mod .. " + O", hl.dsp.exec_cmd("firefox"))
        hl.bind(mod .. " + Q", hl.dsp.window.close())
        hl.bind(mod .. " + V", hl.dsp.window.float())
        hl.bind(mod .. " + Z", hl.dsp.layout("togglesplit"))
        hl.bind(mod .. " + X", hl.dsp.layout("swapsplit"))
        hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
        hl.bind(mod .. " + S", hl.dsp.group.toggle())

        hl.bind(mod .. " + H", hl.dsp.focus({ direction = "l" }))
        hl.bind(mod .. " + J", hl.dsp.focus({ direction = "d" }))
        hl.bind(mod .. " + K", hl.dsp.focus({ direction = "u" }))
        hl.bind(mod .. " + L", hl.dsp.focus({ direction = "r" }))

        -- Group Binds
        hl.bind(mod .. " + CONTROL + N", hl.dsp.group.next())
        hl.bind(mod .. " + CONTROL + P", hl.dsp.group.prev())
        hl.bind(mod .. " + CONTROL + G", hl.dsp.group.lock_active())
        hl.bind(mod .. " + CONTROL + O", hl.dsp.window.move({ out_of_group = true }))
        hl.bind(mod .. " + CONTROL + H", hl.dsp.window.move({ into_group = "l" }))
        hl.bind(mod .. " + CONTROL + J", hl.dsp.window.move({ into_group = "d" }))
        hl.bind(mod .. " + CONTROL + K", hl.dsp.window.move({ into_group = "u" }))
        hl.bind(mod .. " + CONTROL + L", hl.dsp.window.move({ into_group = "r" }))

        -- Workspaces 1-10
        for i = 1, 10 do
          local ws = tostring(i % 10)
          hl.bind(mod .. " + " .. ws, hl.dsp.focus({ workspace = i }))
          hl.bind(mod .. " + SHIFT + " .. ws, hl.dsp.window.move({ workspace = i }))
          hl.bind(mod .. " + CONTROL + " .. ws, hl.dsp.group.active({ index = i }))
        end

        -- OBS Studio Numpad Keycode Forwarding
        local obs_keys = {
          { i = "code:90", o = "Q" }, -- KP_0
          { i = "code:87", o = "W" }, -- KP_1
          { i = "code:88", o = "E" }, -- KP_2
          { i = "code:89", o = "R" }, -- KP_3
          { i = "code:79", o = "T" }, -- KP_7
          { i = "code:81", o = "Y" }, -- KP_9
          { i = "code:91", o = "U" }, -- KP_Decimal
        }
        for _, k in ipairs(obs_keys) do
          hl.bind(k.i, hl.dsp.send_shortcut({
            mods = "",
            key = k.o,
            window = "class:^(com\\.obsproject\\.Studio)$",
          }))
        end

        -- Media & Audio Keys
        hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
        hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl pause"), { locked = true })
        hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
        hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
        hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
        hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"), {
          locked = true,
          repeating = true,
        })
        hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%-"), {
          locked = true,
          repeating = true,
        })

        -- Mouse Binds
        hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
        hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

        -- Window & Layer Rules
        hl.window_rule({
          name = "livesplit-one",
          match = { title = "^(LiveSplit One)$" },
          float = true,
          size = "700 1000",
        })
        hl.layer_rule({
          name = "noctalia",
          match = { namespace = "noctalia-background-.*$" },
          ignore_alpha = 0.5,
          blur = true,
          blur_popups = true,
        })
        hl.layer_rule({
          name = "noctalia-no-anim",
          match = {
            namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
          },
          no_anim = true,
        })

        -- Resize Submap
        hl.bind(mod .. " + R", hl.dsp.submap("resize"))
        hl.define_submap("resize", function()
          hl.bind("L", hl.dsp.window.resize({ x = 20, y = 0, relative = true }), { repeating = true })
          hl.bind("H", hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { repeating = true })
          hl.bind("K", hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { repeating = true })
          hl.bind("J", hl.dsp.window.resize({ x = 0, y = 20, relative = true }), { repeating = true })
          hl.bind("Escape", hl.dsp.submap("reset"))
          hl.bind(mod .. " + C", hl.dsp.submap("reset"))
        end)
      '';
    };

    home.sessionVariables = {
      NIXOS_OZONE_WL = "1";
    };

    home.persistence."/persist" = {
      directories = [
        {
          directory = ".local/state/noctalia";
        }
      ];
    };
  };
}
