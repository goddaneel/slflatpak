### set
set positional-arguments
set export
set shell := ["bash", '-uc']



### variable
_gs_image_name := "slflatpak-builder"
_gs_container_name := "demo"



### target
default:
        just --list --unsorted


podman-build:
        podman build --pull=always --tag "{{_gs_image_name}}" "."
        podman image prune --force


podman-rmi:
        podman image prune --force
        podman rmi "{{_gs_image_name}}"
        podman image prune --force


podman-up:
        podman compose --in-pod=false up -d


podman-down:
        podman compose down


podman-exec arg1:
        podman compose exec "{{_gs_container_name}}" "{{arg1}}"


podman-bash:
        just podman-down
        just podman-up
        just podman-exec "bash"
