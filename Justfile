### set
set positional-arguments
set export
set shell := ["bash", '-uc']



### target
default:
        just --list --unsorted


podman-build:
        podman build --pull=always --tag "sayshellflatpak_flatpak-builder" "."
        podman image prune --force


podman-rmi:
        podman rmi "sayshellflatpak_flatpak-builder"
        podman image prune --force
