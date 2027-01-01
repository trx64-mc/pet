# Commodore PET

The Commodore PET / CBM series for TRX64U MultiCore on the C64 Ultimate and the Ultimate 64 Elite II (XC7A50T or XC7A100T).

| Core | Folder | Version |
|---|---|---|
| Commodore PET | `cores/pet/` | 0.7.0 |

Each core is a large core: its own bitstream, its own `.cor`, its own app. State in the registry: maintained.

The PET with 40 and 80 columns, its IEEE-488 drive and the datasette port. The picture goes to HDMI and to the A/V port.

## New in 0.7.0

- **Apps on F6**: the core's menu has the page `Apps` as soon as an application with a page of its own is installed, for example the terminal (`terminal.u2a`). You add one in the File Browser of the host with **A** (MultiCore 0.4.1).
- **A USB stick comes back** after a failed transfer. Before, one failed read or write gave the stick up until a restart ([#575](https://github.com/Jondalar/TRX64U-MultiCore/issues/575)).
- **`SD` is on the screen only while an SD card is in.**
- Built with SDK 0.13.0. The bitstreams are those of 0.6.0.

## New in 0.6.0

Built with SDK 0.11.0. The LED choice, `Sync pause` and `Confirm time` are set in MultiCore host 0.4.1.

- **Case LEDs**: in F8 of the host (`LED 1` to `LED 3`) you choose what each LED shows. `Drive` follows the activity of the PET's IEEE-488 drives (they lit no LED before).
- **Optical sound**: the 3.5 mm audio jack is also an optical S/PDIF output (a mini-TOSLINK cable). It carries the sound of the core.
- **Steadier picture for capture devices**: the vertical sync now starts together with the horizontal sync.
- **`Sync pause` and `Confirm time`** follow the host's two settings (F8 of the host): how long the output stays off when the picture mode changes, and how long `Keep this picture?` waits for a key.
- **ROM versions**: the menu names a known dump, and the host's ROM import (F8 System > `Cores and ROMs`, key **I**) finds such a dump under any file name. No file is refused for its checksum. (There are no checksums for the 4040 and 8250 controller ROMs.)
- **A folder up** in the File Browser puts the cursor on the folder you came from.
- **Web page and scripts**: status panels show the machine and the media, the core describes its own operations, and files can be uploaded and downloaded while the core runs.
- **Bug report** in the core's F8 writes the report now. Before, it did nothing ([#563](https://github.com/Jondalar/TRX64U-MultiCore/issues/563)).

## New in 0.5.0

- **For both FPGAs**: a release holds one file for a board with the XC7A50T (`pet.cor`) and one for a board with the XC7A100T (`pet_100T.cor`), with the same version. F8 System of host 0.4.0 shows the board's FPGA. On the card the name is always `pet.cor`.
- **`Reset` and `Restart Core`** are the first two rows of F1. `Reset` resets the machine. `Restart Core` starts the core completely new, as from the host's menu: the core, the ROMs and the settings. The files in the media slots stay in. This needs MultiCore 0.4.0; an older host loads the ROMs again and resets the machine. The rows `Reload ROMs, reset` and `Restart core` in F8 are gone.
- **A web page for the running core**: open the board's address in a browser and enter the PIN of the host's page. The page shows the core's menu, media and settings. The PIN and the access key for scripts are the host's, one for all cores built with this change; host 0.4.0 sets them (F8, tab Network).
- **One MultiCore folder**: the core finds the library of the network drives in the MultiCore folder of host 0.4.0, no longer only in the flash.

## ROMs

Not in this repository and not in a `.cor`. Put the BASIC, editor, KERNAL and character ROMs into the core's ROM folder; VICE's file names are accepted and the
menu names a missing one.

## Get it

Install from the host menu (F5 Download) once the core is in the [registry](https://github.com/trx64-mc/registry), or take the `.cor` of a
[release](https://github.com/trx64-mc/pet/releases) and copy it to `cores/` on the USB stick or the SD card. `manifest.json` and `SHA256SUMS` beside it give its SHA-256.

## Build

[BUILD.md](BUILD.md). Everything the bitstream is built from is in this repository.

## Issues and changes

Report problems with this core in the [issues of TRX64U MultiCore](https://github.com/Jondalar/TRX64U-MultiCore/issues), not in this repository. [CONTRIBUTING.md](CONTRIBUTING.md).

## Licence

GPL-3.0 ([LICENSE](LICENSE)). Files copied from elsewhere keep their own notices ([LICENSING.md](LICENSING.md), [PROVENANCE.md](PROVENANCE.md)).
