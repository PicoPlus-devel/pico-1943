# pico-1943

**pico-1943** is an emulator of the arcade games **1943: The Battle of Midway** and **1943 Kai: Midway Kaisen** (Capcom, 1987) for RP2350-based microcontroller boards, with video and audio over DVI/HDMI. Besides HDMI, LCD screens are supported, starting with the [Fruit Jam Touch Deck](#fruit-jam-touch-deck) and the [PicoPocket handhelds](#picopocket-and-picopocket-royale). It emulates the original board: the main Z80 CPU with its banked program ROM, the sound Z80 with two Yamaha YM2203 FM sound chips, the two scrolling tile layers, the sprites and the character layer, and the colour PROMs. The i8751 microcontroller that protects the game is replaced by the table of its answers. The emulation is based on the 1943 driver and the Z80 core of [MAME](https://www.mamedev.org/), the YM2203 emulation of MAME's `fm.cpp` and of [ymfm](https://github.com/aaronsgiles/ymfm).

It uses the same menu, display, audio and controller framework as this family of emulators:

- NES: [pico-infonesPlus](https://github.com/PicoPlus-devel/pico-infonesPlus)
- Super Nintendo: [pico-snesPlus](https://github.com/PicoPlus-devel/pico-snesPlus)
- Sega Master System / Game Gear: [pico-smsplus](https://github.com/PicoPlus-devel/pico-smsplus)
- Game Boy / Game Boy Color: [pico-peanutGB](https://github.com/PicoPlus-devel/pico-peanutGB)
- Sega Mega Drive / Genesis: [pico-genesisPlus](https://github.com/PicoPlus-devel/pico-genesisPlus)
- OutRun: [pico-outrun](https://github.com/PicoPlus-devel/pico-outrun)
- Phoenix: [pico-phoenix](https://github.com/PicoPlus-devel/pico-phoenix)
- Moon Cresta: [pico-mooncresta](https://github.com/PicoPlus-devel/pico-mooncresta)
- Pac-Man, Galaga, 1942 and other games: [pico-galagino](https://github.com/PicoPlus-devel/pico-galagino)

**The ROM sets are not included and must be supplied by the user.** They are copyright Capcom and are not distributed with this project.

**updateAll can download the ROM sets.** updateAll, the ROM set installer included in every release as `updateAll.exe` (Windows; a Python version for Linux and macOS is available in pico-bootLoader), downloads the two sets from a third-party database when they are not at hand and installs them on the SD card. The user remains responsible for holding the rights to the sets. See [Game data](#game-data).

***

## Getting started

1. **Flash the emulator.** Download the `.uf2` for your board from the [Releases](https://github.com/PicoPlus-devel/pico-1943/releases) page; the possible configurations are listed under [Supported hardware](#supported-hardware), with the file name for each board and a link to the wiring instructions. Hold BOOTSEL, connect the board over USB, and copy the `.uf2` onto the `RP2350` drive that appears.
2. **Prepare the SD card.** Format a microSD card as FAT32 (recommended) or exFAT. The board creates the folders `/roms/arcade/1943` and `/roms/arcade/1943KAI` the first time it starts with the card inserted, and shows which files are missing.
3. **Copy the ROM sets.** Copy MAME's `1943.zip` into `/roms/arcade/1943` and `1943kai.zip` into `/roms/arcade/1943KAI`, with a card reader, or through *USB drive mode* in the settings menu, which **SELECT** opens from the screen that reports the missing files. One of the two games is enough. The ROM sets are not part of this project, and holding the rights to them is the user's responsibility; [Game data](#game-data) describes which versions are accepted and how the files are recognised, and how `updateAll`, included in every release, installs the sets from a Windows computer.
4. **Play.** Insert the card and power on the board. With both games on the card, a carousel offers them: **UP** and **DOWN** select one, and **A** or **START** starts it. With one, that game starts. Press **SELECT** to insert a coin and **START** to play.

***

## Screenshots

The [graphical menu](#graphical-menu) of the program:

<table>
  <tr>
    <td><img width="250" alt="The splash screen, with an arcade cabinet and the credits" src="docs/screenshots/menu-splash.png" /></td>
    <td><img width="250" alt="The game list, with the title screens of the games" src="docs/screenshots/menu-list.png" /></td>
    <td><img width="250" alt="The settings menu over a running game" src="docs/screenshots/menu-settings.png" /></td>
  </tr>
  <tr>
    <td align="center">Splash screen</td>
    <td align="center">Game list</td>
    <td align="center">Settings over the running game</td>
  </tr>
</table>

The games as the emulator draws them on a board with HSTX video output, with *Tate mode* off. For the two tate orientations, see [Display and tate mode](#display-and-tate-mode).

<table>
  <tr>
    <td><img width="320" alt="Title screen of 1943: The Battle of Midway" src="docs/screenshots/title.png" /></td>
    <td><img width="320" alt="Stage briefing: offensive target, the aircraft carrier below" src="docs/screenshots/briefing.png" /></td>
  </tr>
  <tr>
    <td align="center">1943: title screen</td>
    <td align="center">1943: the briefing before a stage</td>
  </tr>
  <tr>
    <td><img width="320" alt="The player's P-38 over the sea, a formation of enemy planes and clouds" src="docs/screenshots/battle.png" /></td>
    <td><img width="320" alt="Title screen of 1943 Kai: Midway Kaisen, with bombers flying over clouds" src="docs/screenshots/kai-title.png" /></td>
  </tr>
  <tr>
    <td align="center">1943: in the air</td>
    <td align="center">1943 Kai: title screen</td>
  </tr>
</table>

***

## Game data

Two MAME sets are supported, each in its own folder on the SD card:

| Game | MAME set | SD card folder |
| --- | --- | --- |
| 1943: The Battle of Midway | `1943`, or one of its clones `1943u`, `1943j`, `1943ua` | `/roms/arcade/1943` |
| 1943 Kai: Midway Kaisen | `1943kai` | `/roms/arcade/1943KAI` |

The regional versions of 1943 differ only in the three program ROMs of the main CPU. The first complete one is used, in this order: `1943u` (US, Rev C), `1943` (Euro; MAME marks one of its program ROMs as a bad dump), `1943j` (Japan, Rev B), `1943ua` (US). The bootleg sets and 1943 Mark II are not supported. A set takes about 870 KB; the MCU ROM `bm.7k` and the PROMs `bm4.12c` and `bm6.4b` are not needed.

Copy the sets to their folders in either form:

- **The zip as it is**: `1943.zip` and `1943kai.zip`. Merged, split and non-merged sets all work. In MAME's merged `1943.zip` the US and Japanese versions are in subfolders of the archive; they are found there. A split clone set, such as `1943u.zip`, needs the parent `1943.zip` in the same folder.
- **The files, unzipped.** Subfolders named after the set or its clones (`1943`, `1943u`, ...), which unzipping commonly produces, are searched as well.

Files are recognised by their size and CRC32, so a corrupt or different file is never loaded, and their names do not matter. Unzipped files under their MAME names, as updateAll installs them, are found faster: their CRC32 is checked when the game is started rather than when the board starts. The board creates the two folders on first start.

**updateAll installs the sets.** `updateAll.exe`, a program for Windows 10 and 11, is included in every release of pico-1943, among the files at the end of the release page. It runs on a computer with the SD card inserted: it takes `1943.zip` and `1943kai.zip` from a folder of your choice, or downloads them when they are not there, and writes the sets, unzipped, into `/roms/arcade/1943` and `/roms/arcade/1943KAI`. Of 1943 it installs the US version, `1943u`, from a merged `1943.zip`, or from `1943u.zip` together with a split `1943.zip`. It is a single file and needs no installation. The program is not signed, so Windows may show "Windows protected your PC" the first time it is started; select **More info**, then **Run anyway**.

1. Start `updateAll.exe`. It selects a removable drive by itself; under **SD card**, check that it is the card, or choose another.
2. Under **Zip folder**, choose the folder with the MAME zips you already have, if any.
3. Untick the sets that are not wanted. updateAll also installs the sets of other applications of this family, such as pico-galagino and pico-outrun; pico-1943 needs only the sets **1943: The Battle of Midway** and **1943 Kai: Midway Kaisen**, or one of them. The **Status** column shows which sets are already complete on the card.
4. Select **Install**.

By default, zips that are not in the zip folder are downloaded from [ArcadeROMsDB_MiSTer](https://github.com/zakk4223/ArcadeROMsDB_MiSTer), a third-party database that is not part of this project. The user is responsible for holding the rights to the ROM sets, whether they are supplied as zips or downloaded. To use only your own zips, untick **Download missing files**.

updateAll is maintained in [pico-bootLoader](https://github.com/PicoPlus-devel/pico-bootLoader), whose SD-card archive carries it as well. The same installer is also available there as a Python script, `updateAll.py`, for Linux and macOS, and as a PowerShell script, `updateAll.ps1`. The [updateAll README](https://github.com/PicoPlus-devel/pico-bootLoader/blob/main/updateAll/README.md) describes all three and their options.

When both games are on the card, the board starts with a carousel of the two: the title screen of each game, with its name to the right of it, the selected one in colour. **UP** and **DOWN** select a game, **A** or **START** starts it, and **SELECT** opens the settings menu. The bottom line shows the buttons with the names they have on the connected controller, such as O on a DualShock 4. With **Pictures in list** turned off in the settings menu, the carousel is a list of names only. The carousel opens on the game played last and waits until a game is chosen. *Quit game* in the settings menu returns to the carousel. When pico-bootLoader's attract mode starts the emulator, the selection moves between the two games and stops on a randomly chosen one, which blinks and then starts. Any button stops it.

When no set is complete, the board shows a screen that names the missing files. **SELECT** opens the settings menu from that screen; its *USB drive mode* shows the SD card on a computer, so the ROM sets can be copied to it without removing the card. After leaving the menu, the board restarts and looks for the sets again.

**Boards without PSRAM.** The game's data does not fit in the internal SRAM of the RP2350. On boards with PSRAM (for example the Adafruit Fruit Jam) it is built there each time the game starts. On boards without PSRAM, it is copied into the flash memory of the board, after the program, the first time a game is started: the board shows a notice, restarts, copies the set with a dark screen and a blinking LED, and starts the game. Later starts use the copy and do not need the SD card. A copy takes 896 KB of flash. When the flash has room for both games, both are kept; otherwise starting the other game replaces the copy.

***

## Supported hardware

pico-1943 runs on every RP2350 configuration of this family. RP2040 boards are not supported.

| HW_CONFIG | Hardware | Video | Binary |
| --- | --- | --- | --- |
| 1 | Pimoroni Pico DV Demo Base with a Raspberry Pi Pico 2 | PicoDVI | `pico1943_PimoroniDVI_pico2_arm.uf2` |
| 2 | Adafruit DVI Breakout and microSD breakout with a Raspberry Pi Pico 2, or the PicoNES PCB | HSTX | `pico1943_AdafruitDVISD_pico2_arm.uf2` |
| 5 | Adafruit Metro RP2350 | HSTX | `pico1943_AdafruitMetroRP2350_arm.uf2` |
| 6 | Waveshare RP2350-Zero with custom PCB | PicoDVI | `pico1943_WaveShareRP2350ZeroWithPCB_arm.uf2` |
| 7 | Waveshare RP2350-PiZero | PicoDVI | `pico1943_WaveShareRP2350PiZero_arm_piousb.uf2` |
| 8 | Adafruit Fruit Jam | HSTX | `pico1943_AdafruitFruitJam_arm_piousb.uf2` |
| 9 | Waveshare RP2350-USB-A | PicoDVI | `pico1943_WaveShare2350USBA_arm_piousb.uf2` |
| 10 | Spotpear HDMI with a Raspberry Pi Pico 2 | PicoDVI | `pico1943_SpotpearHDMI_pico2_arm.uf2` |
| 12 | Murmulator M1 with a Raspberry Pi Pico 2 | PicoDVI | `pico1943_MurmulatorM1_pico2_arm.uf2` |
| 13 | Murmulator M2 | HSTX | `pico1943_MurmulatorM2_arm.uf2` |
| 14 | Adafruit Feather RP2350 with HSTX Port and TLV320DAC3100 I2S DAC | HSTX | `pico1943_AdafruitFeatherRP2350_TLV320DAC3100_arm_piousb.uf2` |
| 15 | Olimex RP2040-PICO-PC with a Raspberry Pi Pico 2 | HSTX | `pico1943_OlimexPicoPC_arm.uf2` |
| 17 | Pico Computer 3 | HSTX | `pico1943_PicoComputer3_arm.uf2` |
| 18 | PCB for the Waveshare RP2350-PiZero | HSTX | `pico1943_WaveShareRP2350PiZeroLiuPCB_arm_piousb.uf2` |
| 19 | Adafruit Fruit Jam with the Fruit Jam Touch Deck 2.8" | LCD | `pico1943_AdafruitFruitJamTouchDeck_arm_piousb.uf2` |
| 20 | PicoPocket and PicoPocket Royale handhelds with a Raspberry Pi Pico 2 | LCD | `pico1943_PicoPocket_arm.uf2` |

The [PCB for the Waveshare RP2350-PiZero](https://github.com/PicoPlus-devel/pico-infonesPlus#pcb-with-waveshare-rp2350-pizero) (HW_CONFIG 18), designed by Liu Szuping.

The Adafruit Fruit Jam can also be used with the [Fruit Jam Touch Deck 2.8"](https://www.adafruit.com/product/6562) display instead of a monitor (HW_CONFIG 19); see [Fruit Jam Touch Deck](#fruit-jam-touch-deck). The PicoPocket and PicoPocket Royale handhelds (HW_CONFIG 20), with a Raspberry Pi Pico 2, run it with their own display, buttons and speaker; see [PicoPocket and PicoPocket Royale](#picopocket-and-picopocket-royale).

For wiring and assembly instructions, see the setup sections of the [pico-infonesPlus README](https://github.com/PicoPlus-devel/pico-infonesPlus#setup). To flash a board, hold BOOTSEL while connecting it over USB, then copy the `.uf2` file onto the USB drive that appears.

The board runs at 252 MHz. On boards with HSTX video output the second core is free while it feeds the display, and the sound board (the sound CPU and both YM2203s) runs there; the main CPU and the drawing run on the first core. On boards with PicoDVI video output the second core encodes the display, and everything runs on the first core: when a frame takes longer than the display allows, the next picture is not drawn, so the game and its sound keep their speed.

On boards with HSTX video output, the *Overclock* setting runs the board at 384 MHz (core voltage 1.50 V) instead, which gives the drawing more room in busy scenes. The board restarts to apply it, and the game starts again. On boards with PicoDVI video output the clock is tied to the display and the setting is not offered.

Audio is sent over HDMI. Boards with an I2S DAC (configurations 8, 13, 14, 17 and 18) can use it instead through the *External Audio* setting; on the Fruit Jam, plugging in headphones selects it automatically. Configuration 15 also plays the sound on its PWM audio jack. Configuration 19 has no HDMI output and always plays the sound through the speaker or the headphone jack of the Fruit Jam, configuration 20 through the speaker of the handheld (on the PicoPocket Royale also its headphone jack).

***

## Fruit Jam Touch Deck

<img src="docs/images/TouchDeck.jpg" width="400" alt="The Fruit Jam Touch Deck 2.8-inch display (Rev A) on a Fruit Jam">

The [Adafruit Fruit Jam Touch Deck 2.8"](https://www.adafruit.com/product/6562) is a 320 x 240 display that plugs onto the Fruit Jam and is used instead of a monitor. There is no HDMI output. Flash `pico1943_AdafruitFruitJamTouchDeck_arm_piousb.uf2` instead of the Fruit Jam binary.

- With *Tate mode* off, the picture is shown upright, and its 256 lines are scaled to the 240 lines of the display; a line of the display that falls between two lines of the picture shows a mix of both. *Bottom left* and *Bottom right* show it one pixel of the game to one pixel of the display, for the Fruit Jam turned on its side as described for a monitor; see [Display and tate mode](#display-and-tate-mode).
- The board runs as the boards with HSTX video output do: at 252 MHz, or at 384 MHz with *Overclock*, with the sound board on the second core; see [Supported hardware](#supported-hardware).
- The settings menu does not offer the screen mode, the scanline type, *External Audio* or the overscan fix for the menus: the display has no scanlines and no overscan, and the sound always comes from the speaker or the headphone jack of the Fruit Jam.
- The touch screen and the buttons of the Touch Deck are not used.
- The USB-C port of the Fruit Jam appears on a computer as a serial port that carries the emulator's log messages, and in USB drive mode also as a drive. Entering and leaving USB drive mode disconnects and reconnects the serial port for about a second, as the drive is added to it and removed again.

***

## PicoPocket and PicoPocket Royale

| PicoPocket | PicoPocket Royale |
|:--|:--|
| <img src="docs/images/PicoPocket.jpg" height="320" alt="A PicoPocket handheld"> | <img src="docs/images/PicoPocketRoyale.jpg" height="320" alt="A PicoPocket Royale with the pico-infonesPlus menu on its display"> |
| Photo: [Megazoid](https://github.com/Megazoids-Hut) | Photo: [Gavin Knight](https://github.com/DynaMight1124) |

The [PicoPocket](https://github.com/Megazoids-Hut/PicoPocket) and the [PicoPocket Royale](https://github.com/Megazoids-Hut/PicoPocket-Royale) are handhelds by Megazoid's Hut, built around a Raspberry Pi Pico or Pico 2. They have a 320x240 display, a D-pad, four buttons, a speaker and a microSD card slot. The PicoPocket is also described on [Hackster.io](https://www.hackster.io/megazoid/picopocket-cb00f7). Both use the same file, `pico1943_PicoPocket_arm.uf2`. This emulator needs an RP2350, so it runs only on the Pico 2 versions of the handhelds.

- **Controls:** the D-pad, A and B are the controls of player 1, with the buttons of a NES controller: **B** fires, **A** is the special attack, and both together make the plane loop. X (top left) is SELECT, which inserts a coin, and Y (top right) is START, so X + Y opens the settings menu.
- **Picture:** as on the [Fruit Jam Touch Deck](#fruit-jam-touch-deck), and the settings menu leaves out the same entries. The display takes about 19.5 ms to receive a picture, so it shows about 51 pictures per second; the game itself keeps its full speed.
- **Colors:** the display of the PicoPocket (2 inch) needs its colors inverted, the display of the PicoPocket Royale (2.8 inch) does not. Colors are not inverted by default. If the picture looks like a photographic negative, set **Invert Colors** in the settings menu to ON. The choice is stored in `/lcd.txt` on the SD card and applies to every emulator and to [pico-bootLoader](https://github.com/PicoPlus-devel/pico-bootLoader). The file can also be written on a computer: the line `INVERT=1` inverts the colors, `INVERT=0` does not.
- **Sound:** through the speaker, and on the PicoPocket Royale also through the headphone jack. *Volume* in the settings menu sets the level.
- **No PSRAM:** a game is copied into the handheld's flash the first time it starts; see [Game data](#game-data). Both games fit in 4 MB of flash, also when the emulator is started from pico-bootLoader.

***

## Controls

1943 has an eight-way joystick and two buttons for each player, and two players play at the same time. Button 1 fires and button 2 is the special attack, which costs energy; both together make the plane loop.

On a NES controller, **B** fires and **A** is the special attack. On a controller with four face buttons (SNES, Xbox, PlayStation, Wii Classic), the *Button Layout* setting in the settings menu chooses the buttons, as in pico-infonesPlus. **NES**, the default, uses them as a NES controller: the bottom button fires and the right one is the special attack; the left and top buttons also fire. **SNES** uses them as SNES games do: the left button fires and the bottom one is the special attack; the right and top buttons also fire. All arcade games share the setting.

| Action | NES controller | Button Layout SNES | Button Layout NES | Keyboard |
| --- | --- | --- | --- | --- |
| Fire | B | Y, A or X | B, Y or X | Z, V or C |
| Special attack | A | B | A | X |
| Loop | B + A | Y + B | B + A | Z + X |

The two layout columns name the buttons as on a SNES controller. On an Xbox pad, SNES Y, B, A and X are X, A, B and Y; on a PlayStation pad they are Square, Cross, Circle and Triangle.

| Controller | 1943 |
| --- | --- |
| D-pad | Move the plane |
| SELECT | Insert a coin (on release) |
| START | 1 player start |
| START on the second controller | 2 player start |
| START + A | Frame rate display on/off |
| SELECT + START | Settings menu |

The first controller plays player 1 and the second controller player 2: the second USB controller, or the controller on the second GPIO port. USB game controllers, NES and SNES controllers on the GPIO ports and the Wii Classic controller (player 1) are supported, as in the other emulators of this family. On the PicoPocket handhelds, their own buttons are the controls of player 1; see [PicoPocket and PicoPocket Royale](#picopocket-and-picopocket-royale). The fire button has a rapid fire setting, *Rapid Fire on B*, named after the NES controller's button; the special attack has none, since each press costs energy. The coin is inserted when SELECT is released, and only when no other button was pressed while it was held, so opening the settings menu does not insert a coin. While START is held, A switches the frame rate display (top left, in the border) on or off; the same setting is also in the settings menu.

The DIP switches are at MAME's defaults: difficulty 8 of 16 (normal), 1 coin for 1 credit, 2 credits for a 2 player game, continue allowed, demo sounds on.

***

## Display and tate mode

1943 was made for a monitor mounted on its side: the original picture is 224 pixels wide and 256 pixels tall. The *Tate mode* setting chooses how it is shown, in the same way as in the other arcade games of this family:

| Tate mode | Picture | For |
| --- | --- | --- |
| Off (default) | Turned upright and shown in the centre of the screen. On boards with HSTX video output, all 256 lines are scaled to the height of the screen; a screen line that falls between two lines of the picture shows a mix of both. On boards with PicoDVI output, the 256 lines are fitted into the 240 of the screen by leaving out every sixteenth line. | A normal monitor or TV |
| Bottom left | The picture turned so that it is upright on a monitor turned 90 degrees clockwise, pixel exact. | A monitor turned 90 degrees clockwise, so that its bottom edge is on the left |
| Bottom right | The same picture, rotated by 180 degrees. | A monitor turned 90 degrees counter-clockwise, so that its bottom edge is on the right |

The setting takes effect immediately and is saved with the other settings. The settings menu itself is not rotated.

<table>
  <tr>
    <td><img width="320" alt="Tate mode Bottom left: the game turned on its side, the score along the left edge" src="docs/screenshots/tate-bottom-left.png" /></td>
    <td><img width="320" alt="Tate mode Bottom right: the same picture rotated by 180 degrees, the score along the right edge" src="docs/screenshots/tate-bottom-right.png" /></td>
  </tr>
  <tr>
    <td align="center">Bottom left</td>
    <td align="center">Bottom right</td>
  </tr>
</table>

Both pictures appear upright once the monitor is turned as described in the table above.

***

## Settings menu

**SELECT + START** opens the settings menu during the game; in the carousel, **SELECT** alone does. Besides *Tate mode*, it offers the screen mode with or without scanlines (on boards with HSTX output; PicoDVI boards have no scanlines), the FPS overlay, audio on/off, the button layout, rapid fire on B, the external audio output, the volume of the speaker or audio jack on the Fruit Jam, the Feather RP2350 with the TLV320DAC3100, the Olimex RP2040-PICO-PC and the PicoPocket handhelds (a short tune plays while it is selected), *Invert Colors* on the PicoPocket handhelds, the Fruit Jam VU meter, *Overclock* (HSTX boards, see [Supported hardware](#supported-hardware)), *Reset Game*, the controller test, BOOTSEL mode, USB drive mode, the [theme, startup tune and button clicks](#graphical-menu) of the menu and *System info*. With both games on the card it also offers *Quit game*, which returns to the menu that chooses the game. When started from pico-bootLoader, it also offers *Return to boot loader*.

The settings are stored on the SD card in `/settings_ARC.dat`, a file shared by all arcade games of this family. The game has no save states, and high scores are not kept after a reset or power cycle. The game chosen last is kept in `/roms/arcade/1943/LASTSET.TXT`.

### Graphical menu

<img src="docs/screenshots/menu.png" alt="The splash screen, the game list, the settings over a running game and the list with another game selected">

- The game list, the settings and the messages have the same look, with the colors selected with **Theme** in the settings menu: *Dark*, *Light* or *NES grey*. The settings open in a panel; during a game, the game remains visible around and through it.
- Changed settings are saved when the settings are closed, also when that is done with an entry such as *Reset Game*. **UNDO** takes back the changes made since the settings were opened, and **DEFAULT** restores the default values; SELECT goes to these two buttons. A change that restarts the board asks for confirmation first.
- The monitor of the cabinet on the splash screen shows a title screen and a few seconds of the game, repeated for as long as the splash screen is shown.
- A short tune is played with the splash screen, and the line under the title ends in a firework on its last chord. The game list then opens as a circle from the firework. The tune starts 4 seconds after the video signal, because a monitor needs a few seconds before it shows a picture. Any button closes the splash screen and ends the tune. The tune can be turned off with **Startup tune** in the settings menu. The splash screen is not shown when the emulator is started from pico-bootLoader.
- With **Pictures in list** in the settings menu, opened from the game list, the title screens in the list are turned on or off.
- While a game is read from the SD card into PSRAM, its title and a progress bar are shown.
- With **Button clicks** in the settings menu, a short click is heard when a button is pressed in the game list or the settings. It is off by default.
- **System info** in the settings menu shows the version, the board the program was built for, a QR code that links to this repository, and the available space and size of the SD card, the flash memory, the internal SRAM and PSRAM.

***

## Building from source

Requirements: the Raspberry Pi Pico SDK (`PICO_SDK_PATH`), Pico-PIO-USB (`PICO_PIO_USB_PATH`) for the configurations that use it, the `arm-none-eabi` toolchain and `picotool`.

```sh
git clone --recursive https://github.com/PicoPlus-devel/pico-1943.git
cd pico-1943
./bld.sh -c 8 -2        # one configuration: HW_CONFIG 8 (Fruit Jam)
./bld.sh -b -c 8 -2     # the same, built for pico-bootLoader (releases_bl/)
./buildAll.sh           # every supported configuration (releases/)
./bld.sh -h             # all options
```

Every configuration must be built with `-2` (RP2350). Two options help when measuring a board, through `EXTRA_CMAKE_ARGS`:

- `-DC1943_FRAME_STATS=1` prints over the serial console, every five seconds, the time a frame takes per part (main CPU, sound board, FM, SSG, drawing) and the time left before the display needs the next frame.
- `-DC1943_FLASH_STORE_TEST=1` runs the game from the flash copy on a board with PSRAM as well, as a board without PSRAM does.

The instruction loop of the Z80 core, `c1943/z80_ops.h`, is generated from MAME's opcode list `c1943/z80.lst` and is checked in, so the build does not need Python. After a change to the list, regenerate it with `tools/z80gen.py c1943/z80.lst c1943/z80_ops.h`. The built-in screensaver image (`DefaultSS444.c`, `DefaultSS555.c`) is made from a frame of the game by `tools/mkdefaultss.py`, the screenshots of this README by `tools/screenshots.sh`, and the menu artwork of pico-bootLoader (`emu/assets/themes/0/1943.png` and `themes/1/1943.png`) by `tools/mkartwork.py` from the frames of `tools/capture_footage.sh`; all take the pictures from your own ROM sets through the host harness. The pictures of the game carousel (`carousel_art.c`) are made from each game's title screen by `tools/carousel_frames.sh` with pico_shared's `tools/mkcarousel.py`, also from your own ROM sets. The picture of the splash screen (`splash_picture.h`) is made from `assets/SplashPicture.png` with pico_shared's `tools/mkpicture8.py`; its cabinet shows the picture of 1943 from the carousel. The moving picture on the cabinet's monitor is made by the same tool from frames of 1943, captured with the host harness. `tools/mkupdateall.py` writes the two sets into pico-bootLoader's `updateAll/updateAll.json` from the ROM table, `c1943/c1943_sets.c`.

### Host test harness

The emulated board in `c1943/` is plain C without Pico dependencies, and also builds for Linux. The host test harness in `hosttest/` runs both games on a PC, writes frames and sound to files or plays them live in a window, compares the sound with ymfm and checks the Z80 core. See [hosttest/README.md](hosttest/README.md).

***

## Credits and licence

- 1943 driver and video emulation: the MAME project, by Paul Leaman; the table of the protection's answers is MAME 0.185's. Z80 CPU core: Juergen Buchmueller and Andrei I. Holub, by way of pico-mooncresta and pico-galagino. These parts are under the BSD-3-Clause licence.
- YM2203 FM emulation: MAME's `fm.cpp` (MAME 0.229), by Jarek Burczynski and Tatsuyuki Satoh, with fixes by Eke-Eke; GPL-2.0-or-later.
- YM2203 SSG emulation: ymfm, by Aaron Giles; BSD-3-Clause.
- See [c1943/LICENSE](c1943/LICENSE) for which file comes from where.
- The ROM loader, the drawing in bands, the flash copy and the host harness follow pico-galagino.
- The research of [Liu Szuping](https://github.com/szuping) for an earlier RP2350 port of 1943 and 1943 Kai (hardware notes, timing and audio measurements, and captures from a real board) served as a reference.
- miniz (inflate and CRC32): Rich Geldreich and others; see the licence text in [third_party/miniz/miniz.c](third_party/miniz/miniz.c).
- updateAll, the ROM set installer included in the releases as `updateAll.exe`: [pico-bootLoader](https://github.com/PicoPlus-devel/pico-bootLoader/tree/main/updateAll), under the GNU General Public License v3.0, built with miniz and cJSON (MIT licence). Its source is in that repository.

### Use of AI

The adaptation of the emulation to the RP2350, the board glue, the host harness and the performance and memory work were developed by Frank Hoedemakers with the help of [Anthropic Claude](https://www.anthropic.com/claude) (Opus 5.5, Opus 5.6 and Fable 5.2).

### Licence

The project is distributed under the GNU General Public License v3.0; see [LICENSE](LICENSE).

1943: The Battle of Midway and 1943 Kai: Midway Kaisen are copyright 1987 Capcom. This project is not affiliated with Capcom or with the MAME project.
