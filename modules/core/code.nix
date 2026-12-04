{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Python development
    python3
    uv

    # Rust development
    rustc
    cargo
    rust-analyzer
    rustfmt
    clippy

    # C and C++ development
    gcc
    clang
    cmake
    gdb
    pkg-config
  ];
}
