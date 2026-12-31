# History of changes

## v0.5

- **Faster startup.** Unzipped ROM files on the SD card, as updateAll installs them, are no longer read in full at startup, so the list of games appears sooner.
- **Damaged ROM files.** On a board without PSRAM, a set with a damaged file could restart the board over and over while it was copied into flash. The board now reports that the game could not be copied.
- **Adafruit Fruit Jam Touch Deck.** The game now runs on an Adafruit Fruit Jam with the [Fruit Jam Touch Deck 2.8"](https://www.adafruit.com/product/6562) display instead of a monitor, with sound from the speaker or the headphone jack of the Fruit Jam. *Tate mode* works with the Fruit Jam turned on its side. See [Fruit Jam Touch Deck](https://github.com/PicoPlus-devel/pico-1943#fruit-jam-touch-deck) in the readme.
- **USB controllers.** A USB controller that briefly stopped responding stayed unresponsive until it was plugged in again. It now recovers by itself.
- **Button layout.** A NES controller now fires with B and uses A for the special attack. Controllers with four face buttons follow the new *Button Layout* setting, as in pico-infonesPlus. NES, the default, fires with the bottom button and uses the right one for the special attack. SNES fires with Y and uses B for the special attack. Rapid fire follows the fire button and is now called *Rapid Fire on B*.
- **Volume.** *Fruit Jam Volume Control* in the settings menu is now called *Volume* and also sets the level of the Feather RP2350 with the TLV320DAC3100 and the audio jack of the Olimex RP2040-PICO-PC. A short tune plays while it is selected, so you can hear the level.
- **Game list.** The game played last no longer starts by itself after ten seconds: the list waits until you choose a game.

## v0.4

- **Game carousel.** With both games on the SD card, the menu at start-up now shows the title screen of each game, with its name next to it. When pico-bootLoader's attract mode starts the game, the carousel first moves to the one it picked (*1943* or *1943 Kai*).
- Includes the changes of v0.3_bl (see [HISTORY.md](https://github.com/PicoPlus-devel/pico-1943/blob/main/HISTORY.md)), which so far were only in pico-bootLoader's SD-card archive.

## v0.3_bl

This version is built for [pico-bootLoader](https://github.com/PicoPlus-devel/pico-bootLoader) only, and is included in its SD-card archive. It has no release of its own: without pico-bootLoader, keep using v0.3.

- **Attract mode.** pico-bootLoader's new attract mode can now start the game with a random one of the sets on the card (*1943* or *1943 Kai*). Press any button to play yourself.
- Built with Pico SDK 2.3.1. This leaves a little more memory free, about 4.4 KB.
- On boards with HSTX video and no PSRAM, a progress bar is now shown while a game is copied into flash, instead of a blank screen.

## v0.3

- **Pico Computer 3.** The game now runs on the [Pico Computer 3](https://github.com/UKTailwind/Pico-Computer-3): HDMI, sound through HDMI or the audio jack, USB controllers, PSRAM, and NES or SNES controllers and a Wii Classic controller on the I/O header. The pin assignment may still change. See [Pico Computer 3](https://github.com/PicoPlus-devel/pico-infonesPlus#pico-computer-3) in the pico-infonesPlus readme. Thanks to javavi.
- **PCB for the Waveshare RP2350-PiZero.** The game now runs on a PCB for the Waveshare RP2350-PiZero, designed by szuping: HDMI, sound through HDMI or the audio jack, a USB controller on the PIO-USB port, NES and SNES controller ports, and a socket for an ESP32 module that connects Bluetooth controllers through [BlueRetro](https://github.com/darthcloud/blueretro). The PCB design is not yet available. See [PCB with Waveshare RP2350-PiZero](https://github.com/PicoPlus-devel/pico-infonesPlus#pcb-with-waveshare-rp2350-pizero) in the pico-infonesPlus readme.
- **NES and SNES controllers on the controller ports are now read with the same timing as a real console**, on all boards. Thanks to javavi.
- Under pico-bootLoader, the settings menu entry that goes back to the bootloader is now called **Return to boot loader**.
- Fixed: on boards with HSTX video, with *Display Mode* set to DVI, the picture could randomly drop out, and now and then a single line was shown shifted to the right for one frame.
- **Pico Computer 3** (updated 15 November 2026): the NES and SNES controllers on the I/O header moved to other pins. See [Pico Computer 3](https://github.com/PicoPlus-devel/pico-infonesPlus#pico-computer-3) in the pico-infonesPlus readme for the new pins, and download `pico1943_PicoComputer3_arm.uf2` again.

## v0.2

- **No more dots or lines in the picture with Overclock on.** On boards with HSTX video, some TVs and monitors showed small dots or short dotted lines while Overclock was on. The picture is now clean, and the built-in USB port can still be used for controllers and USB drive mode. Thanks to szuping for the hint that led to this fix.
- **The Video Clock Fix setting has been removed.** It is no longer needed. On a board where it was turned on, a USB controller on the built-in USB port works again.
- **Overclock** now runs the board at 384 MHz instead of 378 MHz.
- **No scanlines on boards with PicoDVI output.** With *Tate mode* off they did not display well, so the scanline screen mode is no longer offered on these boards. A saved scanline setting switches to the mode without scanlines.
- **USB keyboard in the menus.** Enter selects and Esc goes back.
- Fixed: on the Adafruit Fruit Jam and other boards with PIO-USB, USB controllers were often not found at start-up.

## v0.1.2

- ~~**New setting: Video Clock Fix** (Pico 2 or PicoNES PCB, Adafruit Metro RP2350, Murmulator M2 and Olimex RP2040-PICO-PC). Turn it on if your TV or monitor shows small dots or lines in the picture with Overclock on. A USB controller can then no longer be used; use a NES, SNES or Wii controller instead.~~ Removed in v0.2.
- ~~On the Adafruit Fruit Jam and Feather RP2350 the Video Clock Fix is always on.~~

## v0.1.1

- Fixed: on boards without PSRAM, such as a Pico 2 on the PicoNES PCB, start-up stopped with an "Out of memory" error when the ROM sets were on the SD card as unzipped files, the way updateAll installs them.

## v0.1

Initial release.

- 1943 and 1943 Kai with sound, on every RP2350 board of this family. With both ROM sets on the card, a menu at start-up chooses the game.
- The game ROMs are not included. Copy MAME's `1943.zip` to `/roms/arcade/1943` and `1943kai.zip` to `/roms/arcade/1943KAI` on the SD card, as they are or unzipped. The US, European and Japanese versions of 1943 all play. Missing files are named on screen.
- On boards without PSRAM, a game is copied into the flash memory of the board the first time it is started. This happens once and takes a short while; the board restarts for it.
- Two players can play at the same time, the second on a second controller.
- **Tate mode** setting: the picture is turned upright for a normal screen, or shown unrotated for a monitor turned on its side, either way round.
- **Overclock** setting on boards with HSTX video output (for example the Fruit Jam): 378 MHz instead of 252 MHz. The board restarts to apply it.
- Can be started from pico-bootLoader, where it appears in the Arcade category.
- The release includes updateAll.exe, which installs the ROM sets on the SD card from a Windows computer. The readme explains how to use it.
