{
  config,
  osConfig,
  lib,
  pkgs,
  ...
}:

{
  home.stateVersion = osConfig.system.stateVersion;

  programs = {
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      shellAliases = {
        ll = "eza -lah --git --icons";
        ".." = "cd ..";
        "git-log" = "git log --oneline --decorate --graph";
      };

      oh-my-zsh = {
        enable = true;
        plugins = [
          "git"
          "sudo"
          # "command-not-found" (handled by nix-index)
          # "z"
          "extract"
          "history"
          "ssh"
          "python"
          #        "zsh-autosuggestions"
          #        "zsh-syntax-highlighting"
          # "ssh-agent"
          # "gpg-agent"
        ]
        ++ lib.optionals osConfig.virtualisation.docker.enable [
          "docker"
          "docker-compose"
        ];
      };

      history = {
        size = 1000000;
        path = "${config.home.homeDirectory}/.zsh_history";
        extended = true;
        ignoreDups = true;
        ignoreSpace = true;
      };
    };

    starship = {
      enable = true;
      enableZshIntegration = true;
      settings = {
        add_newline = false;
        scan_timeout = 300;
        format = "[░▒▓](#9A348E)$os$username$hostname[>](bg:#DA627D fg:#9A348E)$directory[>](fg:#DA627D bg:#FCA17D)$git_branch$git_status[>](fg:#FCA17D bg:#86BBD8)$c$elixir$elm$golang$haskell$java$julia$nodejs$nim$rust$scala[>](fg:#86BBD8 bg:#06969A)$nix_shell[>](fg:#06969A bg:#33658A)$time[> ](fg:#33658A)$character";

        os = {
          disabled = false;
          style = "bg:#9A348E fg:white";
          symbols.NixOS = "❄ ";
        };

        username = {
          show_always = true;
          style_user = "bg:#9A348E fg:white";
          style_root = "bg:#9A348E fg:red";
          format = "[$user]($style)";
        };

        hostname = {
          ssh_only = false;
          style = "bg:#9A348E fg:white";
          format = "[@$hostname]($style)";
        };

        directory = {
          style = "bg:#DA627D fg:white";
          format = "[ $path ]($style)";
          truncation_length = 3;
          truncation_symbol = "…/";
        };

        git_branch = {
          symbol = "⎇";
          style = "bg:#FCA17D fg:black";
          format = "[ $symbol $branch ]($style)";
        };

        git_status = {
          style = "bg:#FCA17D fg:black";
          format = "[($all_status$ahead_behind )]($style)";
        };

        nix_shell = {
          symbol = "❄";
          style = "bg:#06969A fg:white";
          format = "[ $symbol $state]($style)";
        };

        time = {
          disabled = false;
          time_format = "%R";
          style = "bg:#33658A fg:white";
          format = "[ $time ]($style)";
        };

        character = {
          success_symbol = "[➜](bold green)";
          error_symbol = "[➜](bold red)";
        };
      };
    };

    fzf = {
      enable = lib.mkDefault true;
      enableZshIntegration = true;
    };

    zoxide = {
      enable = lib.mkDefault true;
      enableZshIntegration = true;
    };

    eza = {
      enable = lib.mkDefault true;
      enableZshIntegration = true;
      icons = "auto";
      git = true;
    };

    bat.enable = lib.mkDefault true;
    tealdeer.enable = lib.mkDefault true;

    tmux = {
      enable = lib.mkDefault true;
      plugins = [ pkgs.tmuxPlugins.sensible ];
      terminal = "tmux-256color";
    };
  };
}
