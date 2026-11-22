{ inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;
    settings = {
      bar = {
        widgets = {
          background_opacity = 0.5;
          center = [ "clock" ];
          end = [ "media" "tray" "notifications" "clipboard" "network" "volume" "battery" "control-center" "session" ];
          start = [ "launcher" "workspaces" ];
        };
      };
      location = {
        address = "Tokyo, Japan";
      };
      widgets = {
        clock = {
          font_weight = 700;
          format = "{:%Y-%m-%d %H:%M}";
        };

        network = {
          show_label = false;
        };
      };
      theme = {
        builtin = "Tokyo-Night";
      };
    };
  };
}
