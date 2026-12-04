### FROM
FROM registry.fedoraproject.org/fedora-minimal:latest



### USER
USER root



### RUN
## dnf
# config

# update
RUN dnf upgrade --refresh -y

# install

# clean
RUN dnf autoremove -y
RUN dnf clean all -y


## flatpak
# remote

# update
RUN flatpak update -y

# install

# clean
RUN flatpak uninstall --system --unused --delete-data -y
