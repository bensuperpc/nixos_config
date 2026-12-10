{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Nintendo
    dolphin-emu # Nintendo GameCube/Wii
    #simple64 # Nintendo 64
    rmg # Nintendo 64
    mupen64plus # Nintendo 64
    n64recomp # Nintendo 64
    mesen # NES, Super Nintendo, Game Boy, PC Engine, SMS/Game Gear, WonderSwan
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
    shadps4 # PlayStation 4
    vita3k # PlayStation Vita
    mednafen # PlayStation 1, Sega Saturn, PC Engine and others

    # Sega
    blastem # Sega Genesis/Mega Drive, Master System
    flycast # Sega Dreamcast, Naomi, Atomiswave
    yabause # Sega Saturn

    # Retro and Xbox
    mame # Arcade
    dosbox-staging # DOS
    scummvm # Point-and-click adventures
    ruffle # Flash
    vice # Commodore 64
    openmsx # MSX
    atari800 # Atari 5200
    hatari # Atari ST/STE/TT/Falcon
    stella # Atari 2600 VCS
    ares
    fuse-emulator
    xemu # Xbox
    xenia-canary # Xbox 360
  ];
}
