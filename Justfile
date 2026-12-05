# Set current hostname

hostname := `hostname`

# Aliases

alias t := test
alias s := switch
alias b := boot

# Default command when 'just' is run without arguments
default:
    @just --list

up:
    nix flake update

upp input:
    nix flake update {{ input }}

test:
    #!/usr/bin/env bash
    echo "Testing configuration for {{ hostname }}"
    if sudo nixos-rebuild test --flake .#{{ hostname }}; then
        noctalia msg notification-show '{"app_name":"NixOS","summary":"Test succeeded"}' || true
    else
        status=$?
        noctalia msg notification-show '{"app_name":"NixOS","summary":"Test failed","urgency":"critical","timeout_ms":0}' || true
        exit $status
    fi

switch:
    #!/usr/bin/env bash
    echo "Switching configuration for {{ hostname }}"
    if sudo nixos-rebuild switch --flake .#{{ hostname }}; then
        noctalia msg notification-show '{"app_name":"NixOS","summary":"Switch succeeded"}' || true
    else
        status=$?
        noctalia msg notification-show '{"app_name":"NixOS","summary":"Switch failed","urgency":"critical","timeout_ms":0}' || true
        exit $status
    fi

boot:
    #!/usr/bin/env bash
    echo "Creating boot entry for {{ hostname }}"
    if sudo nixos-rebuild boot --flake .#{{ hostname }}; then
        noctalia msg notification-show '{"app_name":"NixOS","summary":"Boot succeeded"}' || true
    else
        status=$?
        noctalia msg notification-show '{"app_name":"NixOS","summary":"Boot failed","urgency":"critical","timeout_ms":0}' || true
        exit $status
    fi

build host:
    echo "Building configuration for {{ host }}"
    nix build .#nixosConfigurations.{{ host }}.config.system.build.toplevel

diff host=hostname:
    nix build .#nixosConfigurations.{{ host }}.config.system.build.toplevel --out-link result
    nvd diff /run/current-system ./result

lint:
    nix run nixpkgs#nixfmt-tree -- --ci .
    statix check --ignore _hardware-configuration.nix .
    deadnix --fail --exclude modules/hosts/**/_hardware-configuration.nix

deploy host:
    #!/usr/bin/env bash
    if [ "{{ host }}" = "homelab-nixos" ]; then
        ssh -t pve2 'qm snapshot 108 update_$(date -d "today" +"%Y%m%d%H%M")'
        nix run github:artur-sannikov/deploy-rs .#{{ host }}
    else
        nix run github:artur-sannikov/deploy-rs .#{{ host }}
    fi

boot-deploy host:
    #!/usr/bin/env bash
    if [ "{{ host }}" = "homelab-nixos" ]; then
        ssh -t pve2 'qm snapshot 108 update_$(date -d "today" +"%Y%m%d%H%M")'
        nix run github:artur-sannikov/deploy-rs .#{{ host }} -- --boot && \
        ssh -t {{ host }} 'sudo reboot now'
    else
        nix run github:artur-sannikov/deploy-rs .#{{ host }} -- --boot && \
        ssh -t {{ host }} 'sudo reboot now'
    fi
