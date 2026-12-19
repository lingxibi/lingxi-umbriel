{ pkgs, ... }: {
  environment.systemPackages = [
    pkgs.jq
    (pkgs.writeShellScriptBin "pkgs" (builtins.readFile ./scripts/pkgs.sh))
  ];
}
