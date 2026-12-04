{pkgs, ...}:
{

  
home.packages = with pkgs; [
    neovim
    git
    gcc        # often needed for treesitter
    ripgrep    # often needed for telescope
    fd
  ];

  # Symlink the entire directory to ~/.config/nvim
  
  
}
