{ pkgs, inputs, lib, ... }:

{
  imports = [
    inputs.noctalia.nixosModules.default
    inputs.umbriel.nixosModules.default
    inputs.noctalia-greeter.nixosModules.default
  ];

  # 主机名供 flake 按名定位这台机器
  networking.hostName = lib.mkDefault "nixos";

  programs.noctalia = {
    enable = true;
    # 用 nixpkgs 缓存二进制,避免本地编译
    package = pkgs.noctalia;
    recommendedServices.enable = true; # NetworkManager/蓝牙/UPower 供 Noctalia 面板用
  };

  programs.umbriel = {
    enable = true;
    package = pkgs.umbriel;
    portalPackage = pkgs.xdg-desktop-portal-umbriel;
  };

  # 登录管理器:greetd + Noctalia Greeter(与 Shell 同风格)
  programs.noctalia-greeter = {
    enable = true;
    package = pkgs.noctalia-greeter;
    settings = {
      # 默认进 Umbriel 会话
      session.default = "Umbriel";
      cursor.theme = "Bibata-Modern-Ice";
      cursor.size = 24;
    };
  };

  # Umbriel 默认配置里的 `spawn:kitty` 与 Xwayland 依赖
  # mpvpaper/mpv/ffmpeg: Noctalia 视频壁纸插件依赖
  environment.systemPackages = with pkgs; [
    kitty
    xwayland-satellite
    mpvpaper
    mpv
    ffmpeg
    bibata-cursors   
  ];

  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];


  environment.variables.XCURSOR_THEME = "Bibata-Modern-Ice";
  environment.variables.XCURSOR_SIZE = "24";


  environment.etc."xdg/umbriel/config.toml".source = ./umbriel.toml;
  environment.etc."xdg/noctalia/config.toml".source = ./noctalia.toml;


  systemd.user.tmpfiles.rules = [
    "d %h/.config/noctalia 0755 - - -"
    "L %h/.config/noctalia/config.toml - - - - /etc/xdg/noctalia/config.toml"
  ];
}
