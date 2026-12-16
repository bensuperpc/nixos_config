lib: pkg:
builtins.elem (lib.getName pkg) [
  "discord"
  "discord-unwrapped"
  "steam"
  "steam-unwrapped"
  "vscode"
  "vscode-extension-ms-vscode-cpptools"
  "vscode-extension-ms-vscode-remote-remote-containers"

  "rpcs3"
  "n64recomp"
  "veracrypt"

  # AI-related software
  "open-webui"

  # Source-available license, not OSI
  "open-webui"

  # Pulled by vgmtrans
  "libbass"
  "libbassmidi"

  # hardware.enableAllFirmware
  "b43-firmware"
  "broadcom-bt-firmware"
  "facetimehd-firmware"
  "facetimehd-calibration"
  "xone-dongle-firmware"
]
