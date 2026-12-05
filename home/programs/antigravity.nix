# Antigravity IDE Stylix theme extension (synced automatically with Stylix wallpaper/palette)
# Keeps settings.json mutable; select "Stylix" in Color Theme once.
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

let
  c = config.lib.stylix.colors.withHashtag;
  baseTheme = import "${inputs.stylix}/modules/vscode/templates/theme.nix" config.lib.stylix.colors;

  # Tone down bright auto-generated base01/base02 panel surfaces so chrome blends smoothly with base00
  theme = lib.recursiveUpdate baseTheme {
    colors = {
      # Unified dark surfaces (match editor background instead of bright base01/base02)
      "editor.background" = c.base00;
      "sideBar.background" = c.base00;
      "sideBar.border" = "${c.base03}44";
      "sideBarSectionHeader.background" = c.base00;
      "sideBarSectionHeader.border" = "${c.base03}33";
      "activityBar.background" = c.base00;
      "activityBar.border" = "${c.base03}44";
      "activityBar.activeBackground" = "${c.base01}66";
      "titleBar.activeBackground" = c.base00;
      "titleBar.inactiveBackground" = c.base00;
      "titleBar.border" = "${c.base03}44";
      "statusBar.background" = c.base00;
      "statusBar.noFolderBackground" = c.base00;
      "statusBar.border" = "${c.base03}44";
      "panel.background" = c.base00;
      "panel.border" = "${c.base03}44";
      "terminal.background" = c.base00;

      # Tabs & breadcrumbs
      "editorGroupHeader.tabsBackground" = c.base00;
      "editorGroupHeader.tabsBorder" = "${c.base03}44";
      "tab.inactiveBackground" = c.base00;
      "tab.activeBackground" = "${c.base01}55";
      "tab.hoverBackground" = "${c.base01}33";
      "tab.border" = "${c.base03}22";
      "tab.activeBorderTop" = c.base0D;
      "breadcrumb.background" = c.base00;

      # Inputs, dropdowns, popups, chat & lists (subtle dark elevation)
      "input.background" = "${c.base01}44";
      "input.border" = "${c.base03}55";
      "dropdown.background" = c.base00;
      "dropdown.border" = "${c.base03}55";
      "menu.background" = c.base00;
      "menu.border" = "${c.base03}55";
      "editorWidget.background" = c.base00;
      "editorWidget.border" = "${c.base03}55";
      "quickInput.background" = c.base00;
      "notifications.background" = c.base00;
      "chat.requestBackground" = "${c.base01}44";
      "chat.requestBorder" = "${c.base03}44";
      "list.hoverBackground" = "${c.base01}44";
      "list.activeSelectionBackground" = "${c.base01}77";
      "list.inactiveSelectionBackground" = "${c.base01}55";
      "editor.lineHighlightBackground" = "${c.base01}33";
      "editor.selectionBackground" = "${c.base02}66";
      "editorGutter.background" = c.base00;
    };
  };

  themeJson = builtins.toJSON theme;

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
