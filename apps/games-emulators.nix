{ pkgs, pkgsSets, ... }:
{
  environment.systemPackages =
    (with pkgs; [
      # Nintendo
      dolphin-emu # Nintendo GameCube/Wii
      #simple64 # Nintendo 64
      rmg # Nintendo 64
      mupen64plus # Nintendo 64
      n64recomp # Nintendo 64
      snes9x # Super Nintendo Entertainment System
      zsnes2 # Super Nintendo Entertainment System
      bsnes-hd # Super Nintendo Entertainment System
      mgba # Game Boy Advance
      sameboy # Game Boy
      melonds # Nintendo DS
      ryubing # Switch 1 emulator
      eden # Switch 1 emulator
      cemu # Wii U
      azahar # 3DS

      # Sony
      ppsspp-sdl-wayland
      pcsx2 # PlayStation 2
      rpcs3 # PlayStation 3

      # Retro and Xbox
      atari800 # Atari 5200
      hatari # Atari ST/STE/TT/Falcon
      stella # Atari 2600 VCS
      ares
      fuse-emulator
      xemu # Xbox
      xenia-canary # Xbox 360
    ])
    ++ (with pkgsSets.stable-2605; [
      kega-fusion # Sega Genesis/Mega Drive, Sega CD, 32X
      yabause # Sega Saturn
    ]);
}
