{
  flake.modules.homeManager.gui =
    { pkgs, ... }:
    {
      programs.obsidian = {
        enable = true;

        package = pkgs.obsidian.override {
          commandLineArgs = "--force-device-scale-factor=1.5";
        };

        defaultSettings = {
          corePlugins = [
            "file-explorer"
            "global-search"
            "switcher"
            {
              name = "graph";
              settings = {
                "collapse-filter" = false;
                search = "";
                showTags = false;
                showAttachments = false;
                hideUnresolved = false;
                showOrphans = true;
                "collapse-color-groups" = false;
                colorGroups = [ ];
                "collapse-display" = false;
                showArrow = false;
                textFadeMultiplier = 0;
                nodeSizeMultiplier = 1;
                lineSizeMultiplier = 1;
                "collapse-forces" = false;
                centerStrength = 0.518713248970312;
                repelStrength = 10;
                linkStrength = 1;
                linkDistance = 250;
                scale = 3.5555555555555554;
                close = false;
              };
            }
            {
              name = "backlink";
              settings = {
                backlinkInDocument = true;
              };
            }
            "canvas"
            "outgoing-link"
            "tag-pane"
            "page-preview"
            {
              name = "daily-notes";
              settings = {
                folder = "/daily";
                format = "YYYY-MM-DD";
                autorun = false;
              };
            }
            "templates"
            "note-composer"
            {
              name = "command-palette";
              settings = {
                pinned = [
                  "insert-template"
                  "insert-current-date"
                ];
              };
            }
            "editor-status"
            "bookmarks"
            "outline"
            "word-count"
            "file-recovery"
            "bases"
          ];

          hotkeys = {
            "editor:context-menu" = [
              {
                modifiers = [ "Mod" ];
                key = "'";
              }
            ];
          };
          app = {
            # https://obsidian-typings.github.io/obsidian-typings/public/api/obsidian/internals/app-vault-config/AppVaultConfig
            alwaysUpdateLinks = true;
            newFileLocation = "current";
            vimMode = true;
            trashOption = "local";
          };
          appearance = {
            accentColor = "";
            theme = "obsidian";
            showRibbon = true;
            interfaceFontFamily = "Inter";
            textFontFamily = "Inter";
          };
        };

        vaults.notes = {
          target = "Documents/obsidian-notes";
          settings = {
            communityPlugins = with pkgs.obsidianPlugins; [
              dataview
              obsidian-excalidraw-plugin
              obsidian-relative-line-numbers
              obsidian-style-settings
              obsidian-tasks-plugin
              obsidian-vimrc-support
              omnisearch
            ];

            themes = [ pkgs.obsidianThemes.catppuccin ];
          };
        };
      };
    };
}
