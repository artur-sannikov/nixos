# Artur's NixOS & Nix Home Manager configurations

<p align="center">
  <img
    src="https://img.shields.io/badge/License-MIT-yellow.svg"
    alt="License Badge"
    height="20"
  />
</p>

This repository contains NixOS configuration for my desktop, personal, and work
laptops, Hetzner VM, and a small VM running on Proxmox (for my
[homelab](https://codeberg.org/arsann/homelab)). The configurations are based
on a [Nix flake](https://wiki.nixos.org/wiki/Flakes) for easy management and
configuration. Changes are made in `devel` branch and then merged into `main`
branch.

> [!NOTE]
> The configuration follows the dendritic pattern. My old configuration is
> located in the `old-config` branch.

## System Information

- **Desktop environments:** KDE Plasma 6, Niri + Noctalia
- **File systems:** BTRFS/ZFS
- **Shell:** zsh
- **Terminal:** Kitty
- **Editor:** Nixvim

## Updates

Updates are managed via `flake.lock` on my [Forgejo
instance](https://git.asannikov.com/artur/nixos). The workflows are
[public](https://codeberg.org/arsann/nixos/src/branch/main/.forgejo/workflows).

## Secrets

I keep secrets in a private repository and pull them into my configuration with
flake. EmergentMind wrote a [great
post](https://unmovedcentre.com/posts/secrets-management/) on how to implement
this.

## Nixvim

Nixvim is available as a flake output from this repo. To start it, run

```shell
nix run "git+https://codeberg.org/arsann/nixos#nvim"
```

Or if you want to use the `devel` branch:

```shell
nix run "git+https://codeberg.org/arsann/nixos?ref=devel#nvim"
```

## Stuff to Do Manually

Not everything is feasible (still?) to declare. Not an exhaustive list of stuff
to do after the installation:

- Login into Librewolf for syncing
- Login into `gh`
- Login into `fj` (`forgejo-cli`)
- Login into `bw`
- Set up Thunderbird if it asks for password
- Set up `tailscale`
- Install [Better Bibtex](https://retorque.re/zotero-better-bibtex/) for Zotero

## nixos-anywhere Deployment

The script `scripts/nixos-anywhere-deployment.sh` allows the remote deployment
of NixOS machines. I use it to deploy, for example, my Hetzner box, running my
[Git server](https://git.asannikov.com). It handles everything: from disk
configuration to the actual configuration.

The only required environment variable is `NIXOS_ANYWHERE_HOST`.

```shell
export NIXOS_ANYWHERE_HOST=<host>
```

For secrets, I use `pass` utility. The secrets are decrypted by the host SSH
key, which is an entry `nixos_anywhere_ed25519_hostkey`.

If you are deploying a new machine, first generate a unique SSH key for this
machine and add it to `pass`.

```shell
cd /tmp
ssh-keygen -f ./id_ed25519
# This will overwrite the entry
pass insert --multiline --force nixos_anywhere_ed25519_hostkey < /tmp/id_ed25519
nix-shell -p ssh-to-age --run 'cat /tmp/id_ed25519.pub | ssh-to-age'

# Add the generated age key to .sops.yaml

# Then update the key
sops --config ../nix-secrets/.sops.yaml updatekeys ../nix-secrets/secrets.yaml

# Update the flake in nixos main repo
nix flake update nix-secrets

# Remove the generated key
rm /tmp/id_ed25519*

```

After loading the minimal NixOS ISO, run the commands:

```shell
sudo su
passwd
# insert root password
```

## NixOS Builder Machine

I set up a dedicated VM to build NixOS configurations and pushing them to my
Attic cache.

Create a machine with 8 CPUs and 16 GiB of memory and follow the instructions
on setting it up with `nixos-anywhere`.

Create a dedicated Attic token:

```shell
ssh -t hetzner1 sudo atticd-atticadm make-token \
     --sub builder --validity 1y --pull main --push main
```

SSH into the builder machine and

```shell
read -s ATTIC_TOKEN
export ATTIC_TOKEN
attic login main https://cache.asannikov.com $ATTIC_TOKEN
```

## Configuration Mirrors

This configuration is available on my own [Forgejo
instance](https://git.asannikov.com/artur/nixos),
[Codeberg](https://codeberg.org/arsann/nixos) and
[GitHub](https://github.com/artur-sannikov/nixos).
