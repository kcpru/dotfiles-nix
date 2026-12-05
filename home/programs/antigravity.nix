# Antigravity IDE Stylix theme extension (synced automatically with Stylix wallpaper/palette)
# Keeps ~/.config/Antigravity/User/settings.json mutable; select "Stylix" in Color Theme once.
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

let
  themeJson = builtins.toJSON (
    import "${inputs.stylix}/modules/vscode/templates/theme.nix" config.lib.stylix.colors
  );

  packageJson = builtins.toJSON {
    name = "stylix";
    displayName = "Stylix";
    version = "0.0.0";
    publisher = "stylix";
    description = "Theme generated from Stylix colors via Home Manager.";
    categories = [ "Themes" ];
    engines.vscode = "^1.43.0";
    contributes.themes = [
      {
        label = "Stylix";
        uiTheme = if config.stylix.polarity == "light" then "vs" else "vs-dark";
        path = "./themes/stylix.json";
      }
    ];
  };

  stylixExt =
    pkgs.runCommandLocal "stylix-antigravity-theme"
      {
        inherit themeJson packageJson;
        passAsFile = [
          "themeJson"
          "packageJson"
        ];
      }
      ''
        mkdir -p "$out/themes"
        cp "$packageJsonPath" "$out/package.json"
        cp "$themeJsonPath" "$out/themes/stylix.json"
      '';
in
{
  home.file.".antigravity-ide/extensions/stylix.stylix-0.0.0".source = stylixExt;

  # Ensure Antigravity IDE's extensions.json registry lists the Stylix theme extension
  home.activation.registerAntigravityStylix = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    extDir="$HOME/.antigravity-ide/extensions"
    regFile="$extDir/extensions.json"
    extPath="$extDir/stylix.stylix-0.0.0"

    if [ -f "$regFile" ]; then
      tmpFile="$(${pkgs.coreutils}/bin/mktemp)"
      ${pkgs.jq}/bin/jq --arg extPath "$extPath" '
        map(select(.identifier.id != "stylix.stylix")) + [{
          identifier: { id: "stylix.stylix" },
          version: "0.0.0",
          location: {
            "$mid": 1,
            path: $extPath,
            scheme: "file"
          },
          relativeLocation: "stylix.stylix-0.0.0"
        }]
      ' "$regFile" > "$tmpFile"
      run mv "$tmpFile" "$regFile"
    fi
  '';
}
