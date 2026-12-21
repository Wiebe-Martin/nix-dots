{
  config,
  lib,
  pkgs,
  ...
}:

{
  programs.zsh = {
    enable = true;
    dotDir = config.home.homeDirectory;
    autosuggestion.enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = true;
    defaultKeymap = "viins";

    shellAliases = {
      cat = "bat";
      n = "nvim";
      nv = "nvim";
      nvi = "nvim";
    };

    plugins = [
      {
        name = "fzf-tab";
        src = "${pkgs.zsh-fzf-tab}/share/fzf-tab";
        file = "fzf-tab.plugin.zsh";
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

      bindkey '^p' history-search-backward
      bindkey '^n' history-search-forward
      bindkey '^[w' kill-region
      bindkey '^Y' forward-char
      bindkey -r '^F'
      bindkey -s '^f' 'tmux-sessionizer\n'
    ''
    + lib.optionalString config.programs.herdr.enable ''
      bindkey -s '^h' 'herdr-sessionizer\n'
    '';
  };

  home.sessionPath = [ "$HOME/.local/bin" ];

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
        success_symbol = "[→](bold green) ";
        error_symbol = "[→](bold red) ";
        vimcmd_symbol = "[←](bold green) ";
        vimcmd_visual_symbol = "[←](bold yellow) ";
        vimcmd_replace_symbol = "[←](bold purple) ";
        vimcmd_replace_one_symbol = "[←](bold purple) ";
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
