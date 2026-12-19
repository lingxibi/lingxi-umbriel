# fcitx5 theme:Catppuccin Mocha
{ pkgs, ... }:
let
  theme = "catppuccin-mocha-mauve";
  glass = pkgs.runCommand "catppuccin-fcitx5-glass" { } ''
    mkdir -p $out/share/fcitx5/themes/${theme}-glass
    cp -r ${pkgs.catppuccin-fcitx5}/share/fcitx5/themes/${theme}/* \
           $out/share/fcitx5/themes/${theme}-glass/
    cd $out/share/fcitx5/themes/${theme}-glass
    sed -i 's|^# Image=panel.svg|Image=panel.svg|' theme.conf
    sed -i 's|^# Image=highlight.svg|Image=highlight.svg|' theme.conf
    sed -i 's|^Name=.*|Name=Catppuccin Mocha Mauve Glass|' theme.conf
    sed -i 's|fill="#313244"|fill="#313244" fill-opacity="0.78"|' panel.svg
  '';
in
{
  i18n.inputMethod.fcitx5.addons = [ glass ];

  environment.etc."xdg/fcitx5/conf/classicui.conf".text = ''
    Theme=${theme}-glass
    Font="Noto Sans CJK SC 12"
  '';
}
