# Wii-Kaitai

[Kaitai Struct](https://kaitai.io/) definitions for Wii file formats and the formats around
them: WiiConnect24 channels, system files, game archives, NintendoWare (NW4R / NW4C / NW4F),
video containers, and DS / 3DS / Wii U / Switch containers.

Started as a merge of [RiiConnect24/Kaitai-Files](https://github.com/RiiConnect24/Kaitai-Files)
and [WiiLink24/Kaitais](https://github.com/WiiLink24/Kaitais), extended with the formats from
[quatric/nintoolbox](https://github.com/quatric/nintoolbox).

## Compiling

Imports are relative to the repository root:

```bash
kaitai-struct-compiler -t python -I . --outdir out channels/forecast/forecast_file.ksy
```

Tested with kaitai-struct-compiler 0.11.

## Layout

| Folder | Contents |
|---|---|
| `channels/` | WiiConnect24 channels (Check Mii Out, Everybody Votes, Forecast, News, Nintendo Channel, Terebi no Tomo, Today & Tomorrow) |
| `system/` | NAND, WC24, ticket/TMD, Mii, SYSCONF, WAD, U8, ... |
| `games/` | Per-game archives, containers and saves |
| `media/` | Mobiclip, THP, HVQM4, and other video |
| `nitro/` | DS formats |
| `nw4r/`, `nw4c/` | NintendoWare (Wii; 3DS / Wii U) |
| `switch/` | Switch containers |
| `criware/` | CRI middleware |
| `other/` | Cross-platform archives, textures, compression |

Some formats need decompression or decryption first; the `doc:` block of each definition
says so.

## Credits

Original work by [RiiConnect24](https://github.com/RiiConnect24) and
[WiiLink24](https://github.com/WiiLink24). Additions by [quatric](https://github.com/quatric).
Copyright (c) 2026 quatric.

Contact: [quatricsoftware@gmail.com](mailto:quatricsoftware@gmail.com) (no support provided) ·
[Discord](https://discord.gg/GDsUqK498S)

---

More open-source projects from [quatric software](https://quatricsoftware.com/).
