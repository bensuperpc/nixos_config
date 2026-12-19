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

  # Source-available license, not OSI
  "open-webui"

  # Pulled by vgmtrans
  "libbass"
  "libbassmidi"
]
