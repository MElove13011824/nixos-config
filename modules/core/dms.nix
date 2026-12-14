{pkgs,  config, ...}:

{
  programs.dms-shell = {
  enable = true;

  systemd = {
    enable = true;            # dms.service startet automatisch
    restartIfChanged = true;
  };

  
  };
}