{ pkgs, ... }:
{
  # Temporarily disable all dev packages to debug Python 3.13 cython compatibility issue
  home.packages = with pkgs; [
    # ## Lsp
    # nixd # nix

    # ## formating
    # shfmt
    # treefmt
    # nixfmt-rfc-style

    # ## C / C++
    # gcc
    # gdb
    # gef
    # cmake
    # gnumake
    # valgrind
    # llvmPackages_20.clang-tools

    ## Python - Consolidated environment with all packages
    (python312.withPackages (ps: with ps; [
      tkinter
      ipython
      pip
      virtualenv
      requests
      numpy
      pandas
      matplotlib
      pytest
      pillow
    ]))

    nodejs

    # ## Android Tools
    # android-tools # ADB and other Android utilities

    # ## Game Development - temporarily disabled to debug Python issues
    # # unityhub # Unity Hub - temporarily disabled due to build issues
    # # unity-test # Unity Unit Testing Framework
    # # repak # Unreal Engine .pak file library and CLI
    # # ueviewer # Unreal Engine asset viewer/exporter
  ];
}
