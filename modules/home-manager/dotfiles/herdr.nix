{ pkgs, inputs, ... }:
let
  tomlFormat = pkgs.formats.toml { };
in
{
  home.packages = [
    inputs.herdr-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  xdg.configFile."herdr/config.toml".source = tomlFormat.generate "herdr-config.toml" {
    # 初回起動ウィザードをスキップ
    onboarding = false;

    # Nixでバージョン管理しているためバイナリ更新チェックは無効化
    update = {
      version_check = false;
    };

    theme = {
      name = "tokyo-night";
      auto_switch = false;
    };

    terminal = {
      default_shell = "";
      shell_mode = "auto";
      # 新規ペイン/タブで元の作業ディレクトリを引き継ぐ
      new_cwd = "follow";
    };

    ui = {
      # blocked（入力待ち）-> done -> working -> idle の優先度でエージェントを並べる
      agent_panel_sort = "priority";
      status_indicators = "symbols";
      pane_borders = "auto";
      pane_gaps = false;
      show_agent_labels_on_pane_borders = true;
      mouse_capture = true;

      toast = {
        # SSH越しや環境を問わず動作するアプリ内トースト通知
        delivery = "herdr";
        delay_seconds = 1;
      };

      sidebar.agents = {
        rows = [
          [ "state_icon" "workspace" "tab" ]
          [ "pane" "agent" "terminal_title_stripped" ]
        ];
      };
    };

    keys = {
      prefix = "ctrl+b";
      previous_agent = [ "prefix+shift+a" "f7" ];
      next_agent = [ "prefix+a" "f8" ];

      command = [
        {
          key = "prefix+g";
          type = "popup";
          command = "lazygit";
          description = "Run lazygit";
          width = "90%";
          height = "90%";
        }
        {
          key = "prefix+y";
          type = "popup";
          command = "yazi";
          description = "Run yazi";
          width = "90%";
          height = "90%";
        }
      ];
    };
  };
}
