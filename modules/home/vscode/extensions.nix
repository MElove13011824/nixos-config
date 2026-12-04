{ pkgs, ... }:
let
  
in
{
  programs.vscode.profiles.default = {
    extensions =

      (with pkgs.vscode-extensions; [
        ## Languages
        mkhl.direnv
        vscodevim.vim
        yzhang.markdown-all-in-one
        continue.continue
        rust-lang.rust-analyzer
        arrterian.nix-env-selector
        ms-python.python
        ms-python.vscode-pylance
        ms-python.debugpy
        charliermarsh.ruff
        llvm-vs-code-extensions.vscode-clangd
        ziglang.vscode-zig
        tamasfe.even-better-toml

        github.copilot
        github.copilot-chat

        jnoortheen.nix-ide
        mkhl.direnv
        gitlab.gitlab-workflow

    
        ]);

      # ++ (with pkgs.vscode-marketplace; [
       #* 
        #openai.chatgpt
        #ms-vscode.remote-server
        #ms-vscode.remote-ssh
        #ms-vscode.vscode-remote-extensionpack
        #ms-vscode.vscode-python
        #ms-vscode.vscode-javascript-debug
        
      #]);
    
  };
}
