export let eggs = #{
    nushell: #{
      targets: switch SYSTEM.platform {
        "Windows" => "~/AppData/Roaming/nushell/",
        _ => "~/.config/nushell/"
      },
      main_file: "config.nu",
      templates: [ "conf.d/evars.nu", "config.nu" ]
    },
    wezterm: #{
      targets: "~/.config/wezterm/",
      main_file: "wezterm.lua",
      templates: [ "wezterm.lua" ]
    },
    sioyek: #{
      targets: switch SYSTEM.platform {
        "Windows" => "C:/ProgramData/sioyek",
        _ =>  "~/.config/sioyek"
      },
    },
    git: #{
      targets: "~/",
      main_file: ".gitconfig",
      strategy: "merge",
    },
    eww: #{
      targets: "~/.config/eww/",
      main_file: "eww.yuck",
    },
    lazygit: #{
      targets: "~/.config/lazygit",
      main_file: "config.yml",
    },
    nvim: #{
      targets: switch SYSTEM.platform {
        "Windows" => "~/AppData/Local/nvim",
        _ => "~/.config/nvim",
      },
      main_file: "init.lua",
    },
    starship: #{
      targets: "~/.config",
      strategy: "merge",
      main_file: "starship.toml",
    },
    zathura: #{
      targets: "~/.config/zathura",
      main_file: "zathurarc",
    },
    mpv: #{
      targets: "~/.config/mpv",
      main_file: "mpv.conf",
    },
    sway: #{
      targets: "~/.config/sway",
      main_file: "config",
    },
    swaylock: #{
      targets: "~/.config/swaylock",
      main_file: "config",
    },
    swaync: #{
      targets: "~/.config/swaync",
      main_file: "config.json",
    },
    waybar: #{
      targets: "~/.config/waybar",
      main_file: "config.json",
    },
    macchina: #{
      targets: "~/.config/macchina",
      main_file: "macchina.toml",
    },
    tmux: #{
      targets: "~",
      main_file: ".tmux.conf",
      strategy: "merge",
    },
    alacritty: switch SYSTEM.platform {
      "Windows" => "~/AppData/Roaming/alacritty",
      _ => "~/.config/alacritty",
    },
    crush: "~/.config/crush",
    quickshell: "~/.config/quickshell",
    gtk3: "~/.config/gtk-3.0",
    gtk4: "~/.config/gtk-4.0",
};
