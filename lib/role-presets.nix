let
  kdePlasma = [ "platform/kde-plasma" ];
  latestKernel = [ "policy/kernel-latest" ];

  baseDesktopApps = [
    "apps/desktop-runtime"
    "apps/desktop"
    "apps/multimedia"
    "apps/utilities"
    "apps/office"
  ];

  desktopApps = baseDesktopApps ++ [ "apps/utilities-advanced" ];

  workstationApps = desktopApps ++ [
    "apps/dev-all"
    "apps/virtualization"
    "apps/network-servers"
  ];

  everydayApps = [
    "apps/browser"
    "apps/communication"
    "apps/torrent"
    "apps/files"
  ];

  familyApps = baseDesktopApps ++ everydayApps;

  fullApps =
    workstationApps
    ++ everydayApps
    ++ [
      "apps/docker"
      "apps/games"
      "apps/ai"
    ];

  mkGraphicalRole = apps: kdePlasma ++ apps ++ latestKernel;
in
{
  minimal = [ ];

  server = [
    "platform/no-gui"
    "apps/docker"
    "policy/kernel-lts"
  ];

  desktop = mkGraphicalRole desktopApps;
  workstation = mkGraphicalRole workstationApps;
  family = mkGraphicalRole familyApps;
  full = mkGraphicalRole fullApps;
}
