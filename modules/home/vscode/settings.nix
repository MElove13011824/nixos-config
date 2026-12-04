{ lib, pkgs, ... }:
let
  settings = {
      "update.mode" = "none";
      "extensions.autoUpdate" = false;
      "window.titleBarStyle" = "custom";

      "window.menuBarVisibility" = "toggle";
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
      "workbench.statusBar.visible" = false;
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

  home.activation.seedWritableVscodeSettings = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    if [ ! -e "${target}" ]; then
      install -D -m 0644 ${settingsSource} "${target}"
    fi
  '';
}
