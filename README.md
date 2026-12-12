# dmm-flake

Requires downloading the AppImage off of [Nexus Mods](https://www.nexusmods.com/crimsondesert/mods/633?tab=files).

Change the `version` in `flake.nix` as required.

Recommend running `nix profile add path:.` to run it with a nice desktop shortcut.

If you use Nexus downloads, rename the `DMM-handler.desktop` exe in `~/.local/share/applications` to `DMM` and change the file to read-only so it doesn't change back.
