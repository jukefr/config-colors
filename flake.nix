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
        
        # Function to read colors from a specific theme directory
        getColors = themePath: 
          let
            colorsFile = builtins.readFile "${themePath}/colors.json";
            colors = builtins.fromJSON colorsFile;
          in colors;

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

          # Add this to make the output path available at evaluation time
          passthru.outPath = placeholder "out";
        };

        # Function to get all theme names
        getThemeNames = let
          wallpaperDir = ./wallpapers;
          files = builtins.readDir wallpaperDir;
          removeExt = name: builtins.head (builtins.split "\\." name);
        in
          builtins.map removeExt (builtins.attrNames files);

        # Create an attrset of all themes and their colors
        allThemes = let
          themeNames = getThemeNames;
          makeThemeColors = name: {
            ${name} = getColors "${colorschemes}/share/colors/${name}";
          };
        in
          builtins.foldl' (acc: name: acc // (makeThemeColors name)) {} themeNames;

      in {
        packages = {
          colorschemes = colorschemes;
          default = colorschemes;
        };

        # Expose colors directly in the flake outputs
        colors = allThemes;
      }
    );
}
