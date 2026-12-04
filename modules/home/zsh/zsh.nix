{inputs, pkgs, lib, ...}:
 {
  # ... (other imports and lets)

  home.packages = [ pkgs.starship /* other packages */ ];

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    plugins = [
      {
        # Must be before plugins that wrap widgets, such as zsh-autosuggestions or fast-syntax-highlighting
        name = "fzf-tab";
        src = "${pkgs.zsh-fzf-tab}/share/fzf-tab";
      }
      # Removed powerlevel10k plugin here
    ];

    completionInit = ''
      # ... (keep your existing completionInit block unchanged)
    '';

    initContent = ''
      # Removed p10k instant prompt and sourcing

      DISABLE_AUTO_UPDATE=true
      DISABLE_MAGIC_FUNCTIONS=true
      export "MICRO_TRUECOLOR=1"

      setopt sharehistory
      setopt hist_ignore_space
      setopt hist_ignore_all_dups
      setopt hist_save_no_dups
      setopt hist_ignore_dups
      setopt hist_find_no_dups
      setopt hist_expire_dups_first
      setopt hist_verify

      # ... (keep your _fzf_compgen_path, _fzf_compgen_dir, _fzf_comprun functions)

      # Keep zle-line-init and zle-line-finish if needed
      if (( ''${+terminfo[smkx]} )) && (( ''${+terminfo[rmkx]} )); then
        function zle-line-init() {
          echoti smkx
        }
        function zle-line-finish() {
          echoti rmkx
        }
        zle -N zle-line-init
        zle -N zle-line-finish
      fi
    '';
  };

  programs.starship = {
    enable = true;
    settings = lib.mkForce {
      add_newline = false;  # Single-line prompt for compactness
      format = "$username$hostname$directory$git_branch$git_status$character";
      palette = "catppuccin_frappe";

      character = {
        success_symbol = "[❯](mauve)";  # Arrow-like indicator in mauve
        error_symbol = "[❯](red)";
      };
      username = { style = "teal"; };
      hostname = { style = "teal"; };
      directory = { style = "lavender"; };
      git_branch = { style = "peach"; };
      git_status = { style = "pink"; };


      palettes.catppuccin_frappe = {
        rosewater = "#f2d5cf";
        flamingo = "#eebebe";
        pink = "#f4b8e4";
        mauve = "#ca9ee6";  # Adjusted for visibility
        red = "#e78284";
        maroon = "#ea999c";
        peach = "#ef9f76";
        yellow = "#e5c890";
        green = "#a6d189";
        teal = "#81c8be";
        sky = "#99d1db";
        sapphire = "#85c1dc";
        blue = "#8caaee";
        lavender = "#babbf1";
        text = "#c6d0f5";
        subtext1 = "#b5bfe2";
        subtext0 = "#a5adce";
        overlay2 = "#949cbb";
        overlay1 = "#838ba7";
        overlay0 = "#737994";
        surface2 = "#626880";
        surface1 = "#51576d";
        surface0 = "#414559";
        base = "#303446";
        mantle = "#292c3c";
        crust = "#232634";
      };
    };
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };
}
