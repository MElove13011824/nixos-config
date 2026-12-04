{ pkgs, ... }:
{

  programs.obsidian = {
    enable = true;

    vaults.notes.target = "Dokumente/Obsidian";

    defaultSettings.app = {
      alwaysUpdateLinks = true;
      spellcheck = true;
    };

  };


}
