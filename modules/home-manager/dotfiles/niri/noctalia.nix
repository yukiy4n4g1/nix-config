{ pkgs, inputs, config, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  home.packages = with pkgs; [
    cosmic-wallpapers
    pop-wallpapers
    pop-hp-wallpapers
  ];

  programs.noctalia = {
    enable = true;
    settings = {
      wallpaper = {
        default = "${config.xdg.stateHome}/home-manager/gcroots/current-home/home-path/share/backgrounds/pop-hp/tesseract-blue.png";
        directory = "${config.xdg.stateHome}/home-manager/gcroots/current-home/home-path/share/backgrounds/";
      };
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
