{
  description = "Definitive Mod Manager (DMM)";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      packages.x86_64-linux.default = pkgs.appimageTools.wrapType2 (finalAttrs: {
        pname = "DMM";
        version = "5.6.2";

        src = ./DMM_${finalAttrs.version}_amd64.AppImage;

        extraInstallCommands = ''
          install -D "${finalAttrs.contents}/Definitive Mod Manager.desktop" "$out/share/applications/Definitive Mod Manager.desktop"
          install -D "${finalAttrs.contents}/DMM.png" "$out/share/icons/hicolor/128x128/apps/DMM.png"
        '';

        extraPkgs =
          pkgs: with pkgs; [
            glycin-loaders
            kdePackages.kde-gtk-config
          ];
      });
    };
}
