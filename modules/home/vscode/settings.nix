{ lib, pkgs, ... }:
let
  settings = {
      "update.mode" = "none";
      "extensions.autoUpdate" = true;
      "window.titleBarStyle" = "custom";

      "window.menuBarVisibility" = "toggle";
      "window.openFilesInNewWindow" = "off";

      "material-icon-theme.folders.theme" = "classic";
      "vsicons.dontShowNewVersionMessage" = true;
      "explorer.confirmDragAndDrop" = false;
      "editor.fontLigatures" = true;
      "editor.minimap.enabled" = false;
      "workbench.startupEditor" = "none";

      "editor.formatOnSave" = true;
      "editor.formatOnType" = true;
      "editor.formatOnPaste" = true;
      "editor.inlayHints.enabled" = "off";

      "workbench.layoutControl.type" = "menu";
      "workbench.editor.limit.enabled" = true;
      "workbench.editor.limit.value" = 10;
      "workbench.editor.limit.perEditorGroup" = true;
      "workbench.editor.showTabs" = "none";
      "files.autoSave" = "onWindowChange";
      "explorer.openEditors.visible" = 0;
      "breadcrumbs.enabled" = false;
      "editor.renderControlCharacters" = false;
      "workbench.activityBar.location" = "hidden";
      "workbench.statusBar.visible" = true;
      "editor.scrollbar.verticalScrollbarSize" = 2;
      "editor.scrollbar.horizontalScrollbarSize" = 2;
      "editor.scrollbar.vertical" = "hidden";
      "editor.scrollbar.horizontal" = "hidden";
      "workbench.layoutControl.enabled" = false;

      "editor.mouseWheelZoom" = true;

      # C/C++
      "clangd.arguments" = [ "--clang-tidy" "--inlay-hints=false" ];

      # Zig
      "zig.checkForUpdate" = false;
      "zig.zls.path" = "zls";
      "zig.path" = "zig";
      "zig.revealOutputChannelOnFormattingError" = false;
      "zig.zls.enableInlayHints" = false;

      "nix.serverPath" = "nixd";
      "nix.enableLanguageServer" = true;
    #vim keybindings
    
       "vim.leader" = "<space>";
       "vim.normalModeKeyBindingsNonRecursive" = [
    {
      before = [ "<leader>" "f" ];
      commands = [ "workbench.action.quickOpen" ];
    }
  ];
  };
  settingsSource = pkgs.writeText "vscode-user-settings.json" (builtins.toJSON settings);
  target = "$HOME/.config/Code/User/settings.json";
in
{
  home.activation.prepareVscodeSettings = lib.hm.dag.entryBefore [ "linkGeneration" ] ''
    if [ -L "${target}" ] && [[ "$(readlink -f "${target}")" == /nix/store/* ]]; then
      rm -- "${target}"
    fi
  '';

  home.activation.mergeVscodeSettings = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    if [ -e "${target}" ]; then
      tmp="$(mktemp)"
      if ${pkgs.jq}/bin/jq -s '.[0] * .[1]' "${target}" ${settingsSource} > "$tmp"; then
        install -m 0644 "$tmp" "${target}"
      fi
      rm -f "$tmp"
    else
      install -D -m 0644 ${settingsSource} "${target}"
    fi
  '';
}
