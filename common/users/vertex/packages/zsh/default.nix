{ ... }:
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      ls = "lsd";
      vim = "nvim";
      ip = "ip -c";
      cat = "bat";
      weather = "curl wttr.in";
    };
    initContent = ''
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
      zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"
      zstyle ':completion:*' menu select
      if [[ $- == *i* ]] && [ -x "$(command -v tmux)" ] && [ -n "''${WAYLAND_DISPLAY:-''${DISPLAY:-}}" ] && [ -z "''${TMUX:-}" ]; then
          exec tmux new-session -A -s "''${USER}"
      fi
    '';
  };
}
