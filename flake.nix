{
  description = "custom colorscheme generator";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/release-24.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        
        colorschemes = pkgs.stdenv.mkDerivation {
          name = "colorschemes";
          version = "1.0.1";

          src = ./.;

          nativeBuildInputs = with pkgs; [
            pywal16
            imagemagick
          ];

          HOME = "/build/home";

          buildPhase = ''
            mkdir -p $HOME/.cache/wal
            mkdir -p $HOME/.config/wal/templates
            mkdir -p $out/share/colors
            mkdir -p $out/share/wallpapers

            cp -r templates/. $HOME/.config/wal/templates/
            
            for wallpaper in wallpapers/*; do
              filename=$(basename "$wallpaper")
              name_without_ext=''${filename%.*}
              
              ${pkgs.pywal16}/bin/wal -i "$wallpaper" -ste
              
              mkdir -p "$out/share/colors/$name_without_ext"
              mkdir -p "$out/share/wallpapers/$name_without_ext"
              cp -r $HOME/.cache/wal/. "$out/share/colors/$name_without_ext/"
              cp "$wallpaper" "$out/share/wallpapers/$name_without_ext/wallpaper.png"
            done
          '';

          dontInstall = true;
        };

      in {
        packages = {
          colorschemes = colorschemes;
          default = colorschemes;
        };
      }
    );
}
