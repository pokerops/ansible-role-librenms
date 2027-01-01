set allow-duplicate-variables := true

import '.devbox/virtenv/pokerops.ansible-utils.molecule/justfile'

MOLECULE_DOCKER_COMMAND := '/lib/systemd/systemd'
MOLECULE_SERVER_DISTRO := 'ubuntu2404'
MOLECULE_CLIENT_DISTRO := 'ubuntu2404'
MOLECULE_CLIENT_DEFAULT_IMAGE := if MOLECULE_CLIENT_DISTRO == "alma10" { "dokken/almalinux-10" } else { "geerlingguy/docker-" + MOLECULE_CLIENT_DISTRO + "-ansible:latest" }
MOLECULE_CLIENT_IMAGE := env_var_or_default("MOLECULE_CLIENT_IMAGE", MOLECULE_CLIENT_DEFAULT_IMAGE)
