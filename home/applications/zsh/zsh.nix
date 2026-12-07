{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    enableCompletion = true;

    shellAliases = {
      cat = "bat";
      n = "nvim";
      nv = "nvim";
      nvi = "nvim";
    };

    plugins = with pkgs; [
      {
        name = "zsh-users/zsh-syntax-highlighting";
        src = fetchFromGitHub {
          owner = "zsh-users";
          repo = "zsh-syntax-highlighting";
          tag = "0.8.0";
          sha256 = "iJdWopZwHpSyYl5/FQXEW7gl/SrKaYDEtTH9cGP7iPo=";
        };
        file = "zsh-syntax-highlighting.zsh";
      }
      # {
      #     name = "zsh-users/zsh-completions";
      #     src = fetchFromGitHub {
      #         owner = "zsh-users";
      #         repo = "zsh-completions";
      #         tag = "0.36.0";
      #         sha256 = "XCSC7DyhfnxzKjtbdsu7/pyw8eoVLPdthEoFZ8rBAyo=";
      #     };
      #     file = "zsh-completions.plugin.zsh";
      # }
      # {
      #     name = "zsh-users/zsh-autosuggestions";
      #     src = fetchFromGitHub {
      #         owner = "zsh-users";
      #         repo = "zsh-autosuggestions";
      #         tag = "v0.7.1";
      #         sha256 = "vpTyYq9ZgfgdDsWzjxVAE7FZH4MALMNZIFyEOBLm5Qo=";
      #     };
      #     file = "zsh-autosuggestions.zsh";
      # }
      {
        name = "Aloxaf/fzf-tab";
        src = fetchFromGitHub {
          owner = "Aloxaf";
          repo = "fzf-tab";
          tag = "v1.3.0";
          sha256 = "8atbysoOyCBW2OYKmdc91x9V/Mk3eyg3hvzvhJpQ32w=";
        };
        file = "fzf-tab.zsh";
      }
    ];

    history = {
      size = 5000;
      save = 5000;
      append = true;
      share = true;
      findNoDups = true;
      saveNoDups = true;
      ignoreDups = true;
      ignoreAllDups = true;
      ignoreSpace = true;
    };

    initContent = ''
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
      zstyle ':completion:*' menu no

      zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
      zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

      bindkey -e
      bindkey '^p' history-search-backward
      bindkey '^n' history-search-forward
      bindkey '^[w' kill-region
      bindkey '^Y' forward-char
      bindkey -r '^F'
      bindkey -s '^f' 'tmux-sessionizer\n'
      bindkey -s '^h' 'herdr-sessionizer\n'

      export PATH=$HOME/.local/bin:$PATH
    '';
  };

  home.file.".local/bin".source = ../../../scripts;

  home.sessionVariables = {
    MANPAGER = "bat -plman";
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      add_newline = false;
      format = "$character$directory$git_branch$git_status";

      character = {
        success_symbol = "[➜](bold green) ";
        error_symbol = "[➜](bold red) ";
      };

      directory = {
        truncation_length = 1;
        truncate_to_repo = false;
        style = "bold cyan";
        format = "[$path]($style) ";
      };

      git_branch = {
        style = "bold red";
        format = "[git:\\(](bold blue)[$branch]($style)[\\)](bold blue) ";
      };

      git_status = {
        style = "bold yellow";
        format = "([$all_status]($style) )";
        ahead = "";
        behind = "";
        diverged = "";
        stashed = "";
      };
    };
  };

  programs.bat.enable = true;

  programs.zoxide = {
    enable = true;
    options = [ "--cmd cd" ];
  };

  programs.eza = {
    enable = true;
    icons = "auto";
    enableZshIntegration = true;
    extraOptions = [
      "--group-directories-first"
      "--header"
      "--all"
    ];
  };
}
