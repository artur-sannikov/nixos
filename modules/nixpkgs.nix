{ inputs, self, ... }:
let
  unfreePackages = [
    "corefonts" # Microsoft fonts
    "duplicacy-web"
    "obsidian"
    "slack"
    "steam"
    "steam-unwrapped"
    "via"
    "vista-fonts"
    "wezterm.nvim"
    "zoom"

    # To allow the build of Zotero 10
    # See https://github.com/NixOS/nixpkgs/issues/568692
    "firefox-esr-140-bin-unwrapped"
  ];

  # Zotero 10 runs on the prebuilt Firefox ESR 140
  # See https://github.com/NixOS/nixpkgs/issues/568692
  insecurePackages = [
    "firefox-esr-140-bin-unwrapped"
  ];

  nixpkgsConfig = {
    allowUnfreePredicate = pkg: builtins.elem (inputs.nixpkgs.lib.getName pkg) unfreePackages;
    allowInsecurePredicate = pkg: builtins.elem (inputs.nixpkgs.lib.getName pkg) insecurePackages;
  };

  overlays = [
    (final: prev: {
      stable = import inputs.nixpkgs-stable {
        inherit (final.stdenv.hostPlatform) system;
        config = nixpkgsConfig;
      };
      master = import inputs.nixpkgs-master {
        inherit (final.stdenv.hostPlatform) system;
        config = nixpkgsConfig;
      };
      # mcp 2.x breaks fastmcp-slim, so build mcp-nixos against mcp 1.x
      # Upstream does it in https://github.com/NixOS/nixpkgs/pull/578808
      mcp-nixos = prev.mcp-nixos.override {
        python3Packages = prev.python3Packages.overrideScope (
          pyFinal: _: {
            mcp = pyFinal.mcp_1;
          }
        );
      };
    })
  ]
  ++ builtins.attrValues self.overlays
  ++ [
    # https://github.com/karaolidis/nix-obsidian-extensions
    inputs.nix-obsidian-extensions.overlays.default
  ];
in
{
  flake.modules.nixos.nixpkgs = {
    nixpkgs.overlays = overlays;
    nixpkgs.config = nixpkgsConfig;
  };

  perSystem =
    { system, ... }:
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system overlays;
        config = nixpkgsConfig;
      };
    };
}
