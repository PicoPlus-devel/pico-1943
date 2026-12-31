# pico-1943

**v0.6** adds a graphical menu, with a new look for the game list, settings that open over the running game, three color themes and a splash screen with a tune.

An emulator of the arcade games 1943: The Battle of Midway and 1943 Kai: Midway Kaisen (Capcom, 1987) for RP2350 boards with DVI/HDMI output. Besides HDMI, LCD screens are supported, starting with the Fruit Jam Touch Deck and the PicoPocket handhelds.

# General Info

[Binaries for each configuration and PCB design are at the end of this page](#downloads___).

[See the readme for the supported boards, the game data and the controls](https://github.com/PicoPlus-devel/pico-1943#readme)

> [!IMPORTANT]
> An **RP2350** board is required. The original RP2040 (Pico 1) is not supported.

# Changelog

## v0.6

<img src="https://github.com/PicoPlus-devel/pico-1943/raw/main/docs/screenshots/menu.png" alt="The splash screen, the game list, the settings over a running game and the list with another game selected">

- **Game list.** The list of games has a new look, with larger titles, a frame around the selected game and the number of games. A or Start starts a game, and Select now opens the settings, as in the other emulators. During a game, Select+Start still opens them. The screen shows the buttons with the names on your controller, such as O on a DualShock 4.
- **Settings.** The settings open in a panel, and the game stays visible behind it. The controller test and USB drive mode have a new look as well, and *System info* shows the version, the board and the free space. Changes are saved when the settings are closed.
- **Themes.** Choose Dark, Light or NES grey with *Theme* in the settings menu.
- **Compact game list.** Turn off *Pictures in list* in the settings menu to see only the names.
- **Splash screen.** A new splash screen, with a game playing on the arcade cabinet, a short 8-bit tune and a small firework. *Startup tune* in the settings menu turns it off.
- **Button clicks.** With *Button clicks* in the settings menu, a short click is heard when a button is pressed in the menu. It is off by default.
- **Loading.** While a game is read from the SD card, its title and a progress bar are shown; until now the game list stood still. The screens shown while a game is copied into flash have a new look.
- **PicoPocket.** The controller test in the settings menu shows the built-in buttons, and SELECT + UP leaves it. Before, it did not react and the board had to be switched off.
- **SD card.** When the board was reset while it read the SD card, the card was sometimes not found until the next reset.

See [Graphical menu](https://github.com/PicoPlus-devel/pico-1943#graphical-menu).

## v0.5.1

- **PicoPocket and PicoPocket Royale.** The games now run on these handhelds with a Raspberry Pi Pico 2, with their own display, buttons and speaker, standalone or started from pico-bootLoader. A game is copied into the handheld's flash the first time it starts. See [PicoPocket and PicoPocket Royale](https://github.com/PicoPlus-devel/pico-1943#picopocket-and-picopocket-royale) in the readme.

## previous changes

See [HISTORY.md](https://github.com/PicoPlus-devel/pico-1943/blob/main/HISTORY.md)

<a name="downloads___"></a>
## Downloads by configuration

The ROM set installer for Windows: [updateAll.exe](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/updateAll.exe)

Binaries for each configuration are listed below. Only RP2350-based boards are supported; no RP2040 / Pico 1 binaries are provided.

Wiring and assembly are the same as for the NES emulator; see the [pico-infonesPlus documentation](https://github.com/PicoPlus-devel/pico-infonesPlus#setup) for the RP2350 boards listed below.

### Standalone boards

| Board | Binary |
|:--|:--|
| Adafruit Metro RP2350 | [pico1943_AdafruitMetroRP2350_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_AdafruitMetroRP2350_arm.uf2) |
| Adafruit Fruit Jam | [pico1943_AdafruitFruitJam_arm_piousb.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_AdafruitFruitJam_arm_piousb.uf2) |
| Adafruit Fruit Jam with the Fruit Jam Touch Deck | [pico1943_AdafruitFruitJamTouchDeck_arm_piousb.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_AdafruitFruitJamTouchDeck_arm_piousb.uf2) |
| PicoPocket and PicoPocket Royale with a Pico 2 | [pico1943_PicoPocket_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_PicoPocket_arm.uf2) |
| Adafruit Feather RP2350 with TLV320DAC3100 | [pico1943_AdafruitFeatherRP2350_TLV320DAC3100_arm_piousb.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_AdafruitFeatherRP2350_TLV320DAC3100_arm_piousb.uf2) |
| Waveshare RP2350-PiZero | [pico1943_WaveShareRP2350PiZero_arm_piousb.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_WaveShareRP2350PiZero_arm_piousb.uf2) |

### Breadboard

| Board | Binary |
|:--|:--|
| Pico 2 | [pico1943_AdafruitDVISD_pico2_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_AdafruitDVISD_pico2_arm.uf2) |
| Pimoroni Pico Plus 2 | [pico1943_AdafruitDVISD_pico2_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_AdafruitDVISD_pico2_arm.uf2) |

### PicoNES PCB (PCB required)

| Board | Binary |
|:--|:--|
| Pico 2 / Pico 2 W | [pico1943_AdafruitDVISD_pico2_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_AdafruitDVISD_pico2_arm.uf2) |
| Pimoroni Pico Plus 2 | [pico1943_AdafruitDVISD_pico2_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_AdafruitDVISD_pico2_arm.uf2) |

PCB: [pico_nesPCB_v2.6.zip](https://github.com/PicoPlus-devel/pico-infonesPlus/releases/latest/download/pico_nesPCB_v2.6.zip). [Readme](https://github.com/PicoPlus-devel/pico-infonesPlus#pcb-with-raspberry-pi-pico-or-pico-2-and-pimoroni-pico-plus-2)

3D-printed case: [thingiverse.com/thing:6689537](https://www.thingiverse.com/thing:6689537). When the board is fitted on male headers, use the latest top cover; the older covers assume a Pico soldered flat and leave no room for the USB cable.

### PicoNES Mini PCB, Waveshare RP2350-Zero (PCB required)

| Board | Binary |
|:--|:--|
| Waveshare RP2350-Zero | [pico1943_WaveShareRP2350ZeroWithPCB_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_WaveShareRP2350ZeroWithPCB_arm.uf2) |

PCB: [Gerber_PicoNES_Mini_PCB_v2.0.zip](https://github.com/PicoPlus-devel/pico-infonesPlus/releases/latest/download/Gerber_PicoNES_Mini_PCB_v2.0.zip)

3D-printed case: [thingiverse.com/thing:7041536](https://www.thingiverse.com/thing:7041536)

### PicoNES Micro PCB, Waveshare RP2350-USBA (PCB required)

[Binary](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_WaveShare2350USBA_arm_piousb.uf2)

PCB: [Gerber_PicoNES_Micro_v1.2.zip](https://github.com/PicoPlus-devel/pico-infonesPlus/releases/latest/download/Gerber_PicoNES_Micro_v1.2.zip)

[Build guide](https://www.instructables.com/PicoNES-RaspberryPi-Pico-Based-NES-Emulator/)

### Pimoroni Pico DV

| Board | Binary |
|:--|:--|
| Pico 2 / Pico 2 W | [pico1943_PimoroniDVI_pico2_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_PimoroniDVI_pico2_arm.uf2) |
| Pimoroni Pico Plus 2 | [pico1943_PimoroniDVI_pico2_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_PimoroniDVI_pico2_arm.uf2) |

### SpotPear HDMI

For more info about the SpotPear HDMI see https://spotpear.com/index/product/detail/id/1207.html and https://spotpear.com/index/study/detail/id/971.html.

| Board | Binary |
|:--|:--|
| Pico 2 / Pico 2 W | [pico1943_SpotpearHDMI_pico2_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_SpotpearHDMI_pico2_arm.uf2) |

### Murmulator M1

For more info about the Murmulator see https://murmulator.ru/.

| Board | Binary |
|:--|:--|
| Pico 2 / Pico 2 W | [pico1943_MurmulatorM1_pico2_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_MurmulatorM1_pico2_arm.uf2) |

### Murmulator M2

For more info about the Murmulator see https://murmulator.ru/.

| Board | Binary |
|:--|:--|
| Murmulator M2 | [pico1943_MurmulatorM2_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_MurmulatorM2_arm.uf2) |

### Olimex RP2040-PICO-PC

| Board | Binary |
|:--|:--|
| Olimex RP2040-PICO-PC with a Pico 2 | [pico1943_OlimexPicoPC_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_OlimexPicoPC_arm.uf2) |

### Pico Computer 3

For more info about the Pico Computer 3 see https://github.com/UKTailwind/Pico-Computer-3

| Board | Binary |
|:--|:--|
| Pico Computer 3 (PC3) | [pico1943_PicoComputer3_arm.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_PicoComputer3_arm.uf2) |

### PCB Waveshare RP2350-PiZero

For more info about this PCB, designed by Liu Szuping, see [PCB with Waveshare RP2350-PiZero](https://github.com/PicoPlus-devel/pico-infonesPlus#pcb-with-waveshare-rp2350-pizero). The PCB design is not yet available.

| Board | Binary |
|:--|:--|
| Waveshare RP2350-PiZero (*) | [pico1943_WaveShareRP2350PiZeroLiuPCB_arm_piousb.uf2](https://github.com/PicoPlus-devel/pico-1943/releases/latest/download/pico1943_WaveShareRP2350PiZeroLiuPCB_arm_piousb.uf2) |

This binary is only for the RP2350-PiZero on this PCB.

(*) If you fitted this board with PSRAM and it has a non-Winbond flash chip, apply the [flash_config fix](https://github.com/PicoPlus-devel/pico-infonesPlus#psram-with-a-non-winbond-flash-chip) before flashing the emulator.
