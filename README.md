# Wii-Kaitai

[Kaitai Struct](https://kaitai.io/) definitions for Wii file formats — the WiiConnect24
channels, system files, a few games, and the Mobiclip video containers.

This merges two collections that had drifted apart:

* [RiiConnect24/Kaitai-Files](https://github.com/RiiConnect24/Kaitai-Files) — the broader
  system and channel coverage
* [WiiLink24/Kaitais](https://github.com/WiiLink24/Kaitais) — v3 channel variants, Terebi
  no Tomo, WC24 mail, Wii Fit Plus

95 definitions.

> Note: 25 of the older definitions no longer compile under
> kaitai-struct-compiler 0.11, which rejects a `doc:` key inside `meta:` that
> earlier versions accepted. The rejection is about where the key sits, not
> about the layouts, and is a mechanical fix; it is called out here rather
> than left to be discovered.

## Layout

```
channels/
  check_mii_out/     CMOC .ces list files + the shared list header
  everybody_votes/   voting.bin, first_data.bin, VotesCh.dat
  forecast/          forecast.bin, short.bin, savedata.dat
  news/              news.bin, savedata.dat
  nintendo/          dllist, .info (soft), thumbnail, dstrial — v6 and v3
  terebi_no_tomo/    Japanese TV guide: header, EPG, strings
  uranai/            Today & Tomorrow Channel: ephemeris, colour table, score tables, affinity poses, save
system/              NAND, WC24 (download/friend/mail/send/recv), ticket + TMD,
                     Mii, SYSCONF, Wii Shop, play record, DHCP, IPL save,
                     Wii U WUX disc images, Wii installable titles (WAD),
                     DOL executable header, U8 archives
games/               Mario Kart Wii, My Pokémon Ranch, Wii Fit Plus, room.xml.bin,
                     Animal Crossing City Folk DLC items (.bitm), Swapdoodle BPK1 notes,
                     Super Smash Bros. Brawl's PAC archive, Game & Wario's FZIP container
                     and WARC archive
media/               Mobiclip — Wii, DS, .mods, .moflex, .vx, MOC2/MOC3;
                     THP, HVQM4, RocketVideo and DPG movies
nitro/               the DS SDK generation — NSBMD model containers, DS
                     cartridge header/FNT/FAT
nw4r/                NintendoWare for Revolution — the BRRES archive and its
                     MDL0/TEX0/PLT0 members, BRLYT layouts, BRLAN layout
                     animation, BRFNT bitmap fonts, RWAV wave samples,
                     BRSTM streams
nw4c/                the successor SDK generations to NW4R — NW4C
                     (NintendoWare for CTR/3DS: SARC archives, BFLYT
                     layouts, BFLAN layout animation, BFLIM images, BCH
                     model containers, CWAV wave samples) and NW4F
                     (NintendoWare for Cafe/Wii U: BFRES model
                     containers, FWAV wave samples, GX2/GTX textures) —
                     kept in one folder since they share SARC, BFLYT/
                     BFLAN and the FWAV/CWAV wave layout, but are
                     otherwise two distinct, related SDK lineages
```

## Added from nintoolbox, 2026-09-29 to 2026-10-07

Definitions for the formats nintoolbox gained handlers for since the Griptonite chunk
spec moved over. Most come with their reverse-engineering notes in the `doc:` block;
each was compiled with kaitai-struct-compiler 0.11, and wherever nintoolbox's
`tests/mk_*.py` generator makes a fixture the generated parser was run against it.

| Folder | Definitions |
|---|---|
| `games/` | `abe_bigfile` (Ubisoft Magma ABE BigFile), `jade_bigfile` (Ubisoft Jade `BIG\0`), `arcb` (Sega ARCB), `artefacts_map` (Artefacts Studio `.map`), `blue_castle_big` + `blue_castle_dspi`, `fcat`, `fuax`, `gct0`, `gfmc`, `goliath_pkz_block` + `goliath_pkz_v6` (The Amazing Spider-Man), `harmonix_ark` (decrypted `.hdr`), `hog`, `iga`, `lpak`, `mrqz`, `natsume_bin`, `nibm`, `ninja_nj`, `nsgh_pak` + `nsgh_img` (Guitar Hero Wii), `packv2`, `pckg`, `petz_texl` + `petz_ttpl`, `ptex`, `rcf`, `startrek_wii_tex`, `stgs`, `strt`, `ten_minute_lzss`, `thq_pack`, `wb_l10n`, `wii_res_arc`, `wsi`, `xpk` |
| `nitro/` | `arte_tex`, `atlus_ndx` + `atlus_idx`, `bmg_le`, `camelot_mdlr`, `capcom_cpac`, `capcom_gml1`, `capcom_mods`, `castlevania_spr`, `cing_wpf`, `dsi_tad`, `dsi_export_bin`, `inio_lzo`, `jupiter_pck`, `l5_pac`, `luminous_iear` + `luminous_lze` + `luminous_scb`, `procyon_swd` + `procyon_smd`, `soma_bgp` + `soma_dad` + `soma_obp` + `soma_pcs`, `treasure_mrg` |
| `other/` | `avlz` |

A follow-up batch (2026-10-08) adds, in `games/`: `zoe_hvp`, `namco_nub`, `pda_bra`
(Messiah `.bra`), `pipeworks_bdg`, `krome_rkv`, `shade_bin` + `shade_lz` + `shade_mcb`
(Inazuma Eleven Strikers), `sphc_txf`, `messiah_2df_spr`, `worms_spt`, `ea_schl_ngc`,
`ea_shoc`, `dc2_dcm` and `fakt_fast`; `iga` now also covers version 2 and chunked-LZMA
members.

A further batch (2026-11-23) adds, in `games/`: `ipck` (Tales of Symphonia: Dawn of the New
World), `kp0_pkt` (Power Punch) and `midway_wad` (TNA Impact!), `heatseeker_ffs`, `fgn_blk` (Family Game Night 4),
`fsar` (DJ Hero) and `gamedata_fat` (Battle of Giants: Dinosaurs Strike),
`rubiks_ma`, `coresoft_jpack`, `mama_pkb` (Cooking / Babysitting Mama), `konami_afs` (PES 2012) and
`iarc` (Benjamin Blumchen),
`neko_grp`, `okami_dat`, `omom` (Monster Hunter 3), `nlg_zlib`, `coresoft_nwtx` and `sting_pah`
(Dokapon Kingdom).
Another batch adds `genki_lxhd` + `genki_lxmf` (Spectrobes: Origins), `marvelous_pbin`
(Harvest Moon: Animal Parade), `lllws_tpc` and `hbm` (Home Button Menu data).
A further batch adds `bcpak`, `backyard_bank`, `k11_a2`, `kirby_bgdt`, `black_sheep_bgc`,
`atcd` and `asura_str`.
Plus `acr_mess` (Another Code R), `ndp`, `kwtp`, `atlus_flw0` (Trauma Team), `adev`,
`academy_asb` in `games/` and `criware/aix`.
And `jpc` (JParticle), `nintendo_ast`, `asura_arc`, `frhd` and `abrs` (Sakura Wars).
And `atlus_pak` (Trauma Center), `climax_arc` (Silent Hill: Shattered Memories), `opoona_opkg`, `pak3`
(International Athletics), `pakb` (Secret Files), `zls_pak` (Kid Adventures: Sky Captain) and
`lib_wii_scene` (Lost in Blue: Shipwrecked).
And `gff0` (Trauma Center effects), `ath_tex`, `ffx_sysm` (Earth Seeker) and `fmod_names`.
And `gcax_bank` (Sonic and the Secret Rings), `asf_dsp`, `gan2` (No More Heroes), `fipaftex`,
`ford_wig`, `kirby_bgst3` and `pickups_mix`.
And `mbb_tbl` (Wii Chess), `ohasuta_wces` + `ohasuta_wcdr`, `kt_wiibgm`, `capcom_bgz` (Resident
Evil Archives), `oibb` and `fsg_img` (DJ Hero 2).

Where nintoolbox only detects a container and does not document its inner chunks
(Procyon SWD/SMD, Camelot MDLR, Capcom MODS/GML1), the definition covers the header and
leaves the chunk bodies as raw bytes rather than guessing. `BUG\0` Jade files, encrypted
Ark headers and the DSiWare export's AES layer need a pre-processing step first; the
`doc:` blocks say how.

## Verifying against a real console

Where a definition says something is *validated*, that means the console's own parser
enforces it, and the cited address is a runtime virtual address in the retail DOL:

| Channel | Title | Content |
|---|---|---|
| Forecast (USA v7) | `0001000248414645` | `00000001.app` |
| Forecast Wii Menu banner (USA v7) | `0001000248414645` | `00000005.app` → `arc/banner.rso`; cited as `rso+<file offset>` |
| News (USA v7) | `0001000248414745` | `00000001.app` |
| Everybody Votes (USA v512) | `0001000248414A45` | `00000001.app` |
| Check Mii Out (USA v512) | `0001000248415045` | `00000001.app`, `00000004.app` |
| Nintendo Channel (USA v1792) | `000100024841464A` | `00000001.app` |
| Today & Tomorrow Channel (EU v1 and v512; Korea v1; Japan v512) | `0001000148415650`, `...4B`, `...4A` | main program (LZ11-compressed in the WAD: decompress first), `00000006.app` |

The other cross-check used throughout is the WiiLink24 Go generators, which write with
big-endian `binary.Write` — their structs are byte-exact wire layouts, so a Go struct that
computes to *N* bytes and a console that rejects anything smaller than *N* are two
independent measurements of the same number.

## Notes on specific definitions

### `nintendo/ninch_dllist.ksy` — the header is `0x5EA` bytes, not `0x95`

A `0x95`-byte header is often documented here. The console's validator
(`0x80035F60`) requires every table offset to be `>= 0x5EA`, which is the parser stating
where the header ends; real catalogs put the first table at exactly `0x5EA`.

The validator is also the proof that bytes `0x25`–`0xA4` are a **uniform directory of
sixteen `(count, offset)` pairs** rather than a mixture of named fields and unknown blobs:
it applies byte-for-byte identical code to all sixteen, at `0x25, 0x2D, 0x35, 0x3D, 0x45,
0x4D, 0x55, 0x5D, 0x65, 0x6D, 0x75, 0x7D, 0x85, 0x8D, 0x95, 0x9D`. Four of those slots
(`0x65`, `0x75`, `0x7D`, `0x8D`) are validated but populated by no known generator — they
are directory slots, not padding.

A second, independent witness sits right after the validator: the accessor constructor at
`0x80036380` takes sixteen `addi rN, r4, <disp>` at the same sixteen displacements, with no
conditionals, and writes them out as sixteen `{slot_ptr, file_base}` pairs at `accessor+8i`.
Slots 9, 11, 12 and 14 get live accessors built for them exactly like the eight populated
ones — they are directory slots, not padding, and their entry format is simply unsampled.

The `videos_1` field name is `videos` here, because "videos_1" next to
`recent_recommendations` invites exactly the mix-up documented below.

> Documentation that places a `videos1` table at `0x85`/`0x89` is wrong; this definition
> has it right as `recent_recommendations`. The arithmetic settles it without
> needing the binary: in a real 1,598,720-byte catalog that slot has count 1,320 at offset
> `0x164324`, which at the 234-byte video stride would end 169,140 bytes past EOF. At the
> 6-byte recommendation stride it fits.

### `check_mii_out/first.ksy` — `0x04`–`0x07` is one `u4`

It was split into `id1 (u1) / id2 (u2) / country_code (u1)`. Those are the same bytes as
the `u4` country field that `con_info.ksy` and `mii_list.ksy` declare — and because the
field is big-endian and country codes fit in a byte, the split happened to land
`country_code` on the correct byte while hiding the structure. Byte `0x02`, previously
undifferentiated padding, is the service-discontinued flag.

### `check_mii_out/cmoc_header.ksy`

The 0x20-byte header shared by every CMOC list file, the sub-record header, and the full
tag enum. Three separate CMOC definitions each described this block differently; rather
than silently editing all three, this documents the reconciliation.

The enum includes four tags that appear in no published table — `ER` (`0x4552`),
`XC` (`0x5843`), `XM` (`0x584D`) and `XX` (`0x5858`) — recovered by sweeping the retail
binary for the `li r3, <tag>; blr` getter pattern. **`XC`, `XM` and `XX` are category
tags, not record types**, and the binary carries their membership predicates:
`isXC` accepts `XC`/`PC`/`RC`/`CC`, `isXM` accepts `XM`/`PM`/`IM`/`CM`, and `isXX`
accepts the union plus `XX`. Do not write them into a file.

### `forecast/forecast_savedata.ksy`, `news/news_savedata.ksy` — new

Both channels' complete save files, at `.../data/noerase/savedata.dat`. They share one
32-byte container — a four-byte label (`HAF0` / `HAG0`), a payload, and a trailing CRC-32
over everything before it (standard reflected CRC-32, poly `0xEDB88320`, init `0xFFFFFFFF`,
final inversion). Both definitions carry the validator addresses and Nintendo's own two
failure strings, `NAND data broken.` and `NAND data invalid label.`

Two things a generator has to get right, both recorded in the `doc:` blocks:

* The trailing reserved bytes (8 in Forecast, 12 in News) are never read *and never
  written* — the save routine fills only the payload and the trailer, so on a first save
  they hold whatever the allocator left. The CRC covers them, so write zeros.
* News's `text_speed` at `0x0C` is **not bounds-checked**. The `0..=6` test in that loader
  applies to `news_language` at `0x08`, not to this field, so a value outside `0..7` reads
  a float past the end of an eight-entry table — reachable with an otherwise valid save.

### `check_mii_out/conresult.ksy` — new

The `conresult.cgi` response body. Worth a definition of its own because it is the one
CMOC payload that is served raw: no "MC" container, no AES, no LZ10, no signature — just
a bare array of 0x60-byte records with no file header.

### `games/hsd.ksy`, `games/hsf.ksy` — HAL Laboratory's "sysdolphin" GX runtime

Two faces of the same tool-export format: `hsd.ksy` is the ".dat" archive shipped by Super
Smash Bros. Melee, Kirby Air Ride and the Wii "Terebi no Tomo"/"TV no Tomo" channel; `hsf.ksy`
is the "HSFV037" model export used by Mario Party 4–8 (inside their MPBIN container),
also seen in Kirby Air Ride and Battalion Wars. Both trace back to lib-hsd.c/lib-hsf.c
in the wiimms-szs-tools-plus decoder, which is itself cross-checked against
Ploaj/HSDLib (HSD, MIT licensed C#), Ploaj/Metanoia (HSF, MIT licensed C#), Hudson's own
GPL `hsfview` runtime sources, and — the strongest witness — real retail data: 346 of 352
"Ty\*.dat" item/object files from a Super Smash Bros. Melee disc dump decode to correct,
glTF-validated geometry, and real Mario Party 4 board-piece and character (Luigi, Daisy)
`.hsf` files round-trip through the multi-part decoder.

HSD carries no magic number at all — a decoder has to validate header shape (file size,
relocation table placement, root/reference counts, the ASCII version tag) rather than a
byte string, which is why `hsd.ksy` documents that validation burden instead of a simple
`contents:` match. Its data section is a JOBJ/DOBJ/POBJ/MOBJ/TOBJ object graph reached only
through the relocation table; `hsd.ksy` types every struct in that graph (JOBJ, DOBJ, POBJ,
GX_Attribute, MOBJ/HSD_Material, TOBJ, HSD_Image/HSD_Tlut, HSD_EnvelopeDesc,
HSD_ShapeSetDesc/HSD_ShapeDesc) as `pos:`-addressed instances resolving each 0x20-relative
pointer field to the next struct, stopping only at the GX display-list opcode stream itself
(a small stack machine, not a fixed record, and what `ExportHSDModel` exists to decode).
Verified by compiling the `.ksy` and parsing lib-hsd.c's own two cited fixtures,
`tests/fixtures/{TyBox,PlMr}.dat`: TyBox's root JOBJ's attribute array decoded to the exact
POS/NBT/TEX0/TEX1 layout the source comment describes; PlMr's root JOBJ came back with
subnormal transform floats — which is real Melee character files' "per-fighter root
indirection" (an FTDATA wrapper in place of a plain JOBJ, modeled here as `ftdata`) rather
than a bug, and following its `+0x5C` skeleton pointer instead reached a real joint tree
whose first envelope-weighted POBJ's two-bone influence weights summed to exactly 1.0. The
root/reference tables are what give named, structural entry points into that graph without
a blind scan.

HSF's `count > 1` AttributeHeader case (a mesh part table with more than one named part)
was the missing piece in an earlier pass at this format: it was previously mistaken for
"N repeated raw blocks" and abandoned, when it's actually "N independently-named mesh
parts" — exactly the shape every multi-part or skinned character model uses. Getting this
right (and the two on-disk normal encodings — packed float XYZ vs. signed-byte, detected by
comparing a second header's `data_off` against both possible layouts) is what separates
single-mesh test files from real retail character models.

`hsf.ksy` types every fixed-size record HAL's tool-export format actually has: node
(`0x144` bytes, transform-bearing joints/replicas/meshes sharing one layout, cameras and
lights each reusing the same bytes for unrelated fields), material (60 bytes), attribute/
texture-stage binding (132 bytes), texture (32 bytes) and palette (16 bytes) headers,
cluster (0xA0-byte "HSFCLUSTER"), part, shape, scene fog and map-attribute bounds records,
the matrix section's header+array, and motion headers with their per-target track table.
Verified field-by-field against real fixtures from wiimms-szs-tools-plus's own test suite
(`hsf-features/{camera,light,replica,cluster}.hsf`) by compiling the `.ksy` and parsing
them: camera fov/near/far, light color/kind, replica target-node index and cluster
part-index/weights all came back sane and matched the source values the fixtures were
built from. The two genuinely non-local features — `faces`' type-4 extended-vertex pool and
`motions`' keyframe pool, both addressed via a running sum/max across every other record in
their array rather than a fixed offset — are documented in-line but deliberately left
unparsed, the same way the project already scopes out algorithmic, version-dependent
content elsewhere.

### `games/accf_dlc_bitm.ksy` — new, and a different kind of source

Every other definition here traces back to a retail binary or a console-side validator.
This one doesn't: Animal Crossing City Folk's DLC items were never dumped from a retail
source, so this documents the `.bitm` format as read and written by ACDLC, the community
item editor/creator. The tool's build directory ships no `acdlc.py` — only a PyInstaller
app — so the layout came from extracting its bundled `bitm.py` module out of the frozen
app's PYZ archive and reading the Python 3.10 bytecode directly (no matching decompiler
was available for that bytecode version). Every offset, the nybble-packed flag block, the
one-hot `furniture_genre_1`/`furniture_genre_2` encoding, and the non-zero CRC-32 seed
were then cross-checked by round-tripping a real `.bitm` built with the tool's own
extracted `pack()` through the compiled `.ksy` — all fields matched byte-for-byte except
the fixed-width name strings, where Kaitai (correctly) keeps the trailing NUL padding that
ACDLC strips at the application layer.

### `games/accf_save.ksy` — new

Animal Crossing: City Folk's whole save once the data.bin wrapping is removed (0x40F340 bytes,
`rvforest.dat`): players (wallet, bank, pockets, patterns, letters, catalog, looks), the 10
villagers plus the 10 records NPC_Tool calls "frozen" slots, acres, the 80x80 town items,
buried bits, grass wear, houses, buildings, signs, Nook's, the stalk market, the dressers and
the 256 DLC slots, with the five CRC-32 ranges and seeds in the doc. Offsets are the ones
ACToolkit for the Wii edits saves with; the villager record was cross-checked against DsPet's
NPC_Tool 0.4b, decompiled (birthday, the second name array, current shirt / wallpaper /
flooring, gift slots, state byte). Parsed against a real US save from 2009: names,
catchphrases, birthdays and personalities of all nine residents come out right.

### `nw4r/rwav.ksy`, `nw4c/bxwav.ksy` — new, and they found three bugs

The NintendoWare single-sample wave containers, across all three console
generations: RWAV on the Wii, and FWAV (Wii U, Switch) and CWAV (3DS), which
share one layout and so share one definition. These are the samples that RWAR
/ FWAR / CWAR wave archives and RBNK / BRSAR instrument banks reference, which
is why a loose `.brwav` or `.bcwav` almost always came out of an archive
rather than off a disc.

Ground truth is the sibling
[mobipeg](https://github.com/quatric/mobipeg)'s `libavformat/rwav.c`
demuxer and [wiimms-szs-tools-plus](https://github.com/quatric/wiimms-szs-tools-plus)'s
`DecodeBXWAV`, checked against real files rather than taken on faith:

| Definition | Corpus | Cross-check that had to hold |
|---|---|---|
| `nw4r/rwav.ksy` | 4 real RWAVs carved out of `rv_forest.brsar` (Animal Crossing: City Folk), plus 3 written by mobipeg in each encoding | `len_file` equals the file's real size; the channel table's offsets land on `channel_info`s whose `ofs_adpcm_info` lands on a plausible coefficient block; `loop_end` in nibbles converts to the duration FFmpeg reports |
| `nw4c/bxwav.ksy` | 3 real CWAVs from a retail 3DS BCSAR and 3 real FWAVs from a retail Wii U BFSAR, plus 6 written by mobipeg | every `sized_reference` and `reference` resolves to its declared type id; `len_header` is 0x40; each channel's `sample_data.ofs` lands inside the DATA block; the first coefficient read through the definition equals the byte pair in the hex dump, in the file's own byte order |

Writing them turned up three real defects in mobipeg's demuxer and muxer,
each since fixed there:

* **The block table is a `SizedReference`, not a marker.** Its entries are
  `u16 type_id, u16 padding, u32 offset, u32 size`. Reading the id together
  with its padding as one 32-bit word gives `0x70000000` in a big-endian
  FWAV, which passes by luck, and `0x00007000` in a little-endian CWAV,
  which fails — so every real retail `.bcwav` was rejected outright. The
  channel-info (0x7100) and DSP-ADPCM-info (0x0300) references had the
  mirror-image bug on the write side.
* **The FWAV/CWAV sample-data offset already counts the DATA block's 24
  bytes of padding.** Every real file stores `0x18` for channel zero, not 0.
  Adding the padding a second time started each channel three ADPCM frames
  late and read the same amount past the end: -5.8 dB round-trip SDR against
  RWAV's 80.7 dB on the identical input.
* **The DSP coefficient table's byte order belongs to the codec, not the
  container.** FFmpeg's `adpcm_thp` writes it big-endian and `adpcm_thp_le`
  little-endian, and since there is no `adpcm_thp_le` *encoder*, every CWAV
  written from `adpcm_thp` got a byte-swapped table: -24.1 dB.

The one deviation left standing is cosmetic and recorded in
`rwav.ksy`'s `volume_front_left` doc: retail RWAVs put 8.24 fixed-point unity
(`0x01000000`) in all four channel volumes, and mobipeg writes a bare `1`.
Nothing in a decode path reads them.

### Streams, video containers, and two system formats — new, real samples for all nine

Nine more definitions, spanning both sibling projects: `nw4r/brstm.ksy`
(BRSTM/BFSTM/BCSTM, the streamed siblings of `nw4r/rwav.ksy`/
`nw4c/bxwav.ksy`'s one-shot samples), `media/thp.ksy`, `media/hvqm4.ksy`,
`media/rvid.ksy`, `media/moc3.ksy` and `media/dpg.ksy` from mobipeg, and
`system/wux.ksy`, `nitro/nds.ksy` and `system/wad.ksy` from
`wiimms-iso-tools-plus`. Every one was checked against real files or (where
named below) against the real tool that reads the format, not against the
in-tree source comments alone — which is how two of them turned up
mistakes in those comments.

| Definition | Corpus | Cross-check that had to hold |
|---|---|---|
| `nw4r/brstm.ksy` | 3 real BRSTMs (a Wii U TVii jingle, 2 Mario Power Tennis tracks) + 1 real BFSTM (a Nintendo TVii title-logo jingle) | channel count, sample rate, loop flag, total samples and the first coefficient of every channel match a from-scratch Python re-implementation of mobipeg's demuxer and `ffprobe`, across two container generations (RSTM's channel table is a real two-layer indirection; FSTM/CSTM's is pure arithmetic) |
| `media/thp.ksy` | 3 real GameCube/Wii THP files (Nintendo's own THP Demo Library plus a Wario Land: Shake It cutscene) | full linked-list frame-chain walk lands exactly on `num_frames` for two of them (256 and 811 frames) — THP's chain is lagged by one step, a real property confirmed by hand before it was modelled |
| `media/hvqm4.ksy` | 2 real Mario Kart Wii movies (`MvOpening.h4m`, `MvHowtoPlay.h4m`) | every GOP and every frame record in both entire files parses, with summed video/audio frame counts matching the file header exactly |
| `media/rvid.ksy` | 2 files mobipeg's own encoder produced (no retail RVID sample was found) | the frame-size formula (which uses `vres`, not the doubled `height`, for an interlaced stream — an error this session made once before fixing it) reproduces the real gap between frame-table entries exactly, in both an interlaced RGB565 file and a non-interlaced palette-indexed one |
| `media/moc3.ksy` | 8 real files from an archived MobiClip Windows SDK (7 MOC2/MOC3 `fla2`, 1 MOC3 `vid2`) | the header's own size invariant (`16 + hdr_size + len_payload == filesize`) holds on all 7 `fla2` files; the `vid2` chunk's video/audio split matches exactly on the one real `vid2` file — and corrects three things an in-tree comment in mobipeg's own demuxer gets wrong (`hdr_size` 76, not 64, for MOC2; `field1` 2, not 8/10/14; and the header region is not the byte-identical constant blob it is described as — 68 of its bytes differ in every file) |
| `media/dpg.ksy` | 3 files mobipeg's own muxer produced, one per header generation (no MoonShell-authored file exists on this machine — DPG is homebrew-only, never used by a retail title) | a from-scratch Python GOP-index scan (searching the encoded video for the `0x000001B8` start code) matches the file's own stored index entry for entry |
| `system/wux.ksy` | A synthetic 10-sector image with one deliberately duplicated sector, converted and read back by the real `wit` binary | `wit XINFO` reports the same dedup count ("9 of 10 stored") this definition computes, and `wit XCONVERT` back to WUD reconstructs the original image byte for byte — matching what this definition's own `index`/`stored_sectors` walk reconstructs |
| `nitro/nds.ksy` | 2 real retail DS cartridges (Bomberman Blitz, 1452 files; American Girl - Julie Finds a Way) | every file this definition's FNT/FAT walk resolves — full path, byte offset, size — matches `wit XEXTRACT`'s own output one for one, all 1452 files on the larger cartridge |
| `system/wad.ksy` | 2 real WAD titles (DiskCheck v1.00, 2 contents; Photo Channel v1.1, 8 contents) | every section size/offset and every content's stored (16-byte-then-64-byte rounded) size matches `wit XINFO`, including real cases where the two roundings actually change the number (2712153→2712160, 1892→1904) |

Three real, independently-confirmed mistakes came out of writing these
against real files rather than trusting mobipeg's own source comments:
MOC2's header size is 76 bytes, not the 64 the in-tree comment claims; its
`field1` is 2, not 8/10/14; and the MOC3 header region is **not** the
"constant licence blob (byte-identical across files)" that comment calls
it — measured byte by byte across six real files, its first 160 bytes are
identical but a 68-byte run at `0xA0`-`0xE3` differs in every one. That
last one was caught only by measuring rather than re-reading: the first
draft of `media/moc3.ksy` repeated the "byte-identical" claim verbatim,
and it took a byte-level diff across the corpus to falsify it. All three
are now stated as directly observed in that definition's own doc.
`media/rvid.ksy` also went through one real mistake of this session's own
making — its frame-size formula first used `height` (the interlaced,
doubled value) instead of `vres` (what the container actually stores per
frame), caught by the same real-gap cross-check the table above describes,
not by re-reading the source more carefully.

`media/moc3.ksy`'s `vid2` payload is deliberately incomplete: only the
first chunk's structure is confirmed. mobipeg's own decoder returns
`AVERROR_PATCHWELCOME` the moment a `vid2` chunk's audio portion needs
reading, so no real file has ever been played past its first
audio-bearing chunk by that project's own tooling, and this session's
attempt to locate chunk 1 by walking the stored `chunk_size` forward
landed on bytes that do not parse as a plausible next header. The
definition exposes `first_chunk` rather than an array for exactly that
reason — see its own doc for the full account.

### `channels/uranai/` — Today & Tomorrow Channel, new

The data formats of the Wii fortune channel (fortunes by Media Kobo). Checked against the
European build (v1 and v512, byte-identical once decompressed), the Korean build and the
Japanese build: all three parse with these definitions, and the Korean and Japanese builds,
which store their data independently, give matching fortunes.

| Definition | Covers |
|---|---|
| `ephemeris.ksy` | `logic/wii_ephemeris_decimal_<band>.bin`: 56,978 daily records, nine 9-bit whole-degree longitudes |
| `colour_table.ksy` | lucky-colour rows (text in the EU WAD, embedded binary in Korea and Japan) |
| `score_table_eu.ksy` | the compiled-in 6 x 360 score table (EU and Korea, 28-byte entries) |
| `score_table_jp.ksy` | the Japanese build's table (20-byte entries, static Shift-JIS lines) |
| `affinity.ksy` | `etc/affinity.bin`: group-photo pose blocks |
| `save.ksy` | the 456-byte NAND save |

Things worth knowing before generating or editing any of these:

* **The ephemeris is bit-packed, not three fixed-point words.** Each 12-byte payload is nine
  9-bit degrees, three per 32-bit word; reading the words as `deg / 2^23` looks right
  because the top nine bits are the first field, but is wrong for the other six.
* **The score tables are code, not data files.** They live in the main program, so the
  `.ksy` files describe slices (addresses in each `doc:`). EU and Korea use a 28-byte entry
  whose six line pointers are filled in at run time; Japan uses a 20-byte entry with static
  pointers. Their `score` bytes are identical in all three builds.
* **Only five of the six score tables are used.** The text loader (`0x80026ACC`) fills topics
  0-4 and every caller of the lookup loops over 0-4, so table 5 (natal Sun) is present but
  unreachable.
* **Bands are the same ephemeris at different local midnights.** Band `I` (UTC+9) is the
  only one in the Korean and Japanese builds and is not shipped in the EU WAD.

`verify.py` parses real dumps with the compiled definitions and cross-checks them against
small independent decoders. The full rules, the data formats as tables, and how the
channel's method compares with proper astrology are in the write-up:
[Today & Tomorrow Channel](https://gist.github.com/quatric/222008fe67167e8dcbda6b022b0f7551). A Python reimplementation of the maths is in
[today-fortune](https://github.com/quatric/today-fortune).

### `forecast/` — cross-checked against the channel's Wii Menu banner

The live weather on the Forecast Channel's Wii Menu tile is drawn by a relocatable module,
`arc/banner.rso` in content `00000005.app`, which keeps its full symbol table
(`Banner::setup_ww_layout`, `Forecast::get_weather_now`, …). It is a second, independent
reader of `forecast.bin`, `short.bin` and `savedata.dat`. Reading it alongside the channel
corrected several things in the three forecast definitions:

* **`short.bin` entries `+0x04`/`+0x08` are `local_timestamp`/`global_timestamp`**, not
  opening/closing timestamps. Their difference is the city's UTC offset, and both readers
  compute the city's clock as `utc_now + (local − global)`.
* **The channel does render `short.bin`** (current condition and temperature in the city
  view). It is not data for a Wii Menu "globe".
* **`short.bin`'s `+0x0E` byte is read by nothing.** Both readers use only `+0x04`, `+0x0C`,
  `+0x0F` and `+0x10`; the old "System Menu consumer" note is gone.
* **`region_flag` sets the default units** (`1` → °F + mph, `0`/`2` → °C + km/h). It was
  previously described as a console "region byte". The °F/°C polarity of the save's
  `temperature_unit` is now pinned rather than inferred.
* **`weather_icon_code_2` is the icon ID**: `1`–`33` Japanese, `101`–`126` international,
  bit 15 = night (sun drawn as moon). It has new `icon_id` / `is_night` instances.
* **`message_offset` replaces the forecast** with a ≤ 511-character service message on the
  error screen, and skips all table validation.

The full banner write-up, including its icon table and status codes, is §12 of the
[Forecast Channel document](https://gist.github.com/quatric/23267cf80416303da28ef186551a88df).

## Constraints newly recorded

Contracts a generator has to satisfy, now in `doc:` blocks instead of being folklore:

* **`forecast/forecast_file.ksy`** — Nintendo's internal names for all seven tables,
  recovered from the validator string pool at `0x80199D10` where they appear in
  header-field order. Includes the warning that this file's `short_forecast_table`
  (Nintendo: `WeatherSummary`) is **not** `short.bin` (Nintendo: `WeatherNow`) — the most
  common third-party error about this format, usually arrived at by measuring the
  summary entry's `0x48` stride and assuming it is `short.bin`'s.
* **`forecast/forecast_file_short.ksy`** — `short.bin` has no condition table of its own;
  its codes are validated against `forecast.bin`'s (the console reads the count from
  `forecast.bin+0x30` while walking `short.bin`'s entries), so the pair must be generated
  together.
* **`forecast/` header gates, both files** — `version`'s top 16 bits must be zero (status
  `−3`, no re-download), `closing_timestamp` is an expiry (status `−2`, re-download; an
  expired *download* is `FORE000006`), and `language_code` must equal the console's
  language. Every `location_table` row must be referenced by a long, summary or `short.bin`
  entry. The Wii Menu banner adds decompressed-size limits of `0x32000` (`forecast.bin`)
  and `0x5000` (`short.bin`).
* **`news/news_file.ksy`** — the full validator contract at `0x8000B1EC`: version high
  bits, the two boolean flags, the `0xFF`-terminated language list, `message_offset`
  alignment, and `offset + count * size <= filesize` plus 4-byte alignment for all five
  checked tables (entry sizes `0x0C`, `0x2C`, `0x1C`, `0x10`, `0x18`). The headlines table
  is *not* checked. The console holds 24 of these — one per hour — and revalidates the
  whole set each pass.
* **`uranai/save.ksy`** — the checksum is a plain 32-bit **byte sum** of offsets `0x04` up to
  `0x1C8` (`0x8004574C`), not a CRC, and each Mii record starts with the Mii's create-id, which
  the loader looks up in the Mii Channel database (`0x801941F0`): a Mii that no longer exists
  is dropped. The file is 456 bytes but is read back as `0x1E0`.
* **`everybody_votes/votes.ksy`** — the header is deliberately **packed**: the `u4`
  offsets at `0x15`, `0x1A`, `0x1F`, `0x2A`, `0x35`, `0x3B` and `0x41` sit on odd
  addresses and the console reads them with unaligned `lwz`. Do not add alignment padding.
  Also the exact size bounds and the 2007–2036 timestamp window that rejects a whole pack.

## Known unresolved

* **CMOC `RC` (extended artisan) tail, `0x5C`–`0x5F`.** One reading has a `u2` country
  code at `0x5C` with padding at `0x5E`; another has an "arrow direction" byte at `0x5D`
  and a `u1` country code at `0x5E`. Only the first closes correctly against the embedded
  `RK` record at `0x60`. The `RC` call sites in the binary are request builders
  (`0x8006F3FC`), not layout parsers, so this needs a real `popcrafts_list.ces`.
* **`dllist` slots 9, 11, 12, 14** (`0x65`, `0x75`, `0x7D`, `0x8D`) — validated by the
  console and given live accessors, populated by nobody. Entry format unknown.
* **The CMOC `ER` tag** (`0x4552`) — has a getter, is referenced by no category predicate,
  and no payload has been observed.
* **Forecast `location_zoom_2`** (`+0x15` of a Places entry) — bounds-checked to `<= 3` and
  then read by nothing. `location_zoom_1` is resolved (a 0..9 prominence rank; see
  `forecast_file.ksy`), but this one has no consumer in the channel or its Wii Menu banner.
* **What the Forecast `attribute` byte at `+0x0C` of the long and summary entries *means*.**
  Its type, range and validators are now pinned (`u8`, `<= 5` or `0xFF`, rejects the file),
  but nothing in this title reads it. The channel's Wii Menu banner, the only other retail
  reader of the file, does not read it either, so its semantics are not recoverable from
  the client. A
  retail file gives it 1 for most cities, 5 for a few (Evansville, Gary, Bowling Green, El
  Paso), 4 for a few others (Brasília, Nuuk, Palikir), and 0xFF throughout on Japanese
  versions; a time-zone-ID theory (Nuuk sits in its own zone despite Denmark's country
  code) is unconfirmed
  ([ForecastChannel #5](https://github.com/WiiLink24/ForecastChannel/issues/5)).
* **`uranai/save.ksy`** — the four bytes at `+0x0C` of each Mii record, its `0x20`-byte tail
  and the `0x40`-byte settings block: nothing found reads or writes them.
* **`uranai/affinity.ksy`** — most of the 124-byte person record beyond position, pose id,
  motion slots, frame count and three floats.
* **The `unknown` `u4` at `+0x04` of every CMOC sub-record header.** Read by the display
  code; nothing found that branches on it.

## Credits

Original work by the [RiiConnect24](https://github.com/RiiConnect24) and
[WiiLink24](https://github.com/WiiLink24) projects and their contributors. Both sets are
kept intact here; corrections are limited to the items above and are described rather than
applied silently.

Merge and corrections by [quatric](https://github.com/quatric).

General questions or comments can be sent to
[quatricsoftware@gmail.com](mailto:quatricsoftware@gmail.com). No support is provided.

Companion reverse-engineering write-ups for the channels these describe:
[Forecast](https://gist.github.com/quatric/23267cf80416303da28ef186551a88df) ·
[News](https://gist.github.com/quatric/e571ed2400339867bf9d52701e59db24) ·
[Everybody Votes](https://gist.github.com/quatric/0b852dbe7f4921eed685cdd2ec3bf021) ·
[Check Mii Out](https://gist.github.com/quatric/a54c689066e97770488a880e5e355329) ·
[Nintendo Channel](https://gist.github.com/quatric/d8bb5b80c1a7fb0db9f845a4926aaa75) ·
[Today & Tomorrow](https://gist.github.com/quatric/222008fe67167e8dcbda6b022b0f7551)

Copyright (c) 2026 quatric

### `nw4r/` — checked against a retail disc, not a wiki

Every definition in `nw4r/` was compiled and run over the full contents of an
Animal Crossing: City Folk disc, and each carries assertions that would have
caught a plausible misreading rather than just "it parsed":

| Definition | Corpus | Cross-check that had to hold |
|---|---|---|
| `brres.ksy` | 4625 archives | `num_sections` equals the walked sub-file count plus one |
| `mdl0.ksy` | 7864 models | every model, bone, object and material name resolves in the string pool |
| `tex0.ksy` | 12368 textures | `len_file - ofs_data` matches the mipmap chain the format fields imply |
| `plt0.ksy` | 7095 palettes | `len_file` equals `ofs_data + num_entries * 2` exactly |
| `brlyt.ksy` | 250 layouts | `ofs_text + len_text` stays inside the section for all 547 text boxes |
| `brlan.ksy` | 1303 animations | 24748 curves and 48418 keyframes, every key list the length its curve declares |
| `brfnt.ksy` | 11 fonts | 491 sheets each exactly `len_sheet` bytes; all three CMAP encodings exercised |

Four things in these formats are quietly destructive to get wrong, in the sense
that the file still parses and simply yields the wrong answer.

**MDL0's section table is 13 entries at version 10, not 14.** It is 11 at
versions 8 and 9, 13 at version 10, and 14 at version 11. Getting the count
wrong does not break the section lookups — those are indexed — but it moves
`ofs_name` and the properties block, so the model silently loses its name and
reports a garbage bounding box. Version 10 is rare enough to hide this:
exactly one model out of 7864 on the disc uses it, and that one model is how
the error surfaced.

**BRLYT uses two different offset bases in the same file.** `txl1` and `fnl1`
name offsets are relative to the start of their entry table, twelve bytes into
the section; `mat1` and `txt1` offsets are relative to the start of the section
including its tag. Both were pinned down by locating the strings independently
and subtracting.

**A BRLYT `txt1` stores the reserved length before the used one.** A layout
holding a 34-character Japanese message writes 362 then 68. Reading them the
other way round asks for 362 bytes out of a section with 68 left, which is a
crash rather than a silent error — but only for text that does not fill its
buffer, so an all-ASCII test set never trips it.

**A BRRES folder does not have to contain BRRES sub-files.** Retail archives
carry an `External` folder holding whole foreign files — a `.brseq` sequence
and a `.bfs` whose first bytes are `01 b3 00 00`. `brres.ksy` therefore names
the sub-file types it will parse instead of applying a catch-all, and leaves
anything else as raw bytes; inventing a magic, a size and a version out of a
`.bfs`'s first sixteen bytes is worse than not parsing it.

One more, less dangerous but easy to trip over: **BRFNT offsets are absolute
file offsets that point at section bodies, not at section tags.** `FINF`'s
`ofs_tglp` reads 56 on a font whose `TGLP` section starts at 48. The same
eight-byte skew applies to the `CWDH` and `CMAP` chains.

### `nw4c/` — the 3DS and Wii U generation

Same approach as `nw4r/`: compiled, run over a real corpus, and asserted
against something that would have caught a misreading. The corpus is the
twenty layout archives shipped inside Swapdoodle, and the definitions chain —
`sarc.ksy` unpacks the archives, and the 1866 files it yields are what the
other three were checked against.

| Definition | Corpus | Cross-check that had to hold |
|---|---|---|
| `sarc.ksy` | 20 archives, 1866 members | every member's path hash recomputed from its name and matched |
| `bflyt.ksy` | 299 layouts | 2209 material names clean ASCII; text offsets inside their sections |
| `bflan.ksy` | 900 animations | 19457 curves and 54622 keys, every key list the length its curve declares |
| `bflim.ksy` | 667 images | `len_data * 8` equals padded width × height × the format's bit depth |
| `bch.ksy` | 3 containers | relocation table ends exactly at EOF; all 209 dictionary names resolve in the string table |

The field widths grew from the Wii formats and nothing in the files announces
them, so each was measured rather than assumed: a BFLYT pane name is 24 bytes,
a material name 28, a group name 34, and a group's pane references 24 each; a
BFLAN animation entry's name is 28 and its `pat1` group names sit on a 36-byte
stride. The material width is a good example of how these were settled —
across 2209 materials, reading the field as 32 bytes fails on 455 of them
while 28 holds for all.

**A BFLIM's header is at the end of the file.** Image data starts at offset 0
and a fixed 40-byte `FLIM`+`imag` trailer follows it, so a BFLIM begins with
whatever its first texels happen to be and cannot be identified by its leading
bytes. That trailer is also what makes the format enum verifiable rather than
inherited: 3DS textures are padded to power-of-two dimensions, so dividing
`len_data` by the padded pixel count yields the bit depth directly, and it
comes out exact for all eleven formats present.

**Kaitai note, for anyone extending these.** Two compiler behaviours cost real
time here, both in the Python target. A type whose endianness is computed from
an expression has *every* positional instance compiled behind a test on the
very flag being decided, so a byte-order mark read as an instance of the same
type cannot drive it — `sarc.ksy` reads the mark in a plain outer type and
passes the answer down as a parameter, and nests everything that must follow
that order inside the parameterised type, since a sibling type would silently
inherit the file default instead. Separately, `_index` used inside an
`instances` `pos:` expression miscompiles into an unbound loop variable; the
fix is a one-field `*_ref` type that holds the offset and resolves it.

**`bch.ksy` covers the container, not the content.** A BCH's six regions chain
end to end and the last one finishes exactly at EOF, which is the cheapest way
to confirm a correct read. Its main header is fifteen content groups, each a
*(pointer table offset, count, dictionary offset)* triple relative to the main
header — fifteen is self-evident in the files, since the first dictionary sits
at 0xb4, exactly fifteen twelve-byte triples in. The group ordering is
confirmed semantically rather than assumed: the Mii body container reports one
model named `Mii_body_00`, two materials and two textures (`body`, `Mii_Pen`);
its animation counterpart reports 62 skeletal and 62 material animations; and
the shared-data container reports 63 shaders, whose names are all
`N@DefaultShader`.

What the definition deliberately stops short of is the content itself. Model,
material and animation bodies are pre-baked PICA200 register programs, and
turning those into geometry is a different job from parsing a container. The
dictionaries give every object's name and the pointer tables give where each
body starts.

### `games/pac.ksy`, `nw4c/bfres.ksy`, `nitro/nsbmd.ksy` — new

Added from the same sibling project's ground truth (`wiimms-szs-tools-nintendo`,
`lib-nintendo.c`/`lib-bfres.c`/`lib-nsbmd.c`), each against real retail or
real-tooling samples rather than any format wiki:

| Definition | Corpus | Cross-check that had to hold |
|---|---|---|
| `games/pac.ksy` | 17 archives (all of a Brawl disc's `fighter/Fit*.pac`) | every entry's `data`/`pad` walk lands exactly on the next 0x20-aligned header, through files with up to 13 entries |
| `nw4c/bfres.ksy` | 2 (Splatoon's `SPL_box_duck.bfres`, a Wii U System Settings `gsys.bfres`) | full FMDL→FVTX/FSHP→index-buffer chain resolves on the first; index buffer size equals `index_count * 2` exactly |
| `nitro/nsbmd.ksy` | 6 (`giratina`/`giratina_portal`/`giratina_face`/`kawashima`/`crystal`/`ug_base_cur.nsbmd`) | every shape header's tag reads the constant `0x00100000`; `giratina.nsbmd`'s 27-bone dictionary and `kawashima.nsbmd`'s facial-rig bone names match this project's own prior cross-checks |

**PAC's `name` field is not the fixed template string a single sample
suggests.** Five of the seventeen real files carry `FitPeach`, but two carry
`FitSonic`, and every `*MotionEtc.pac`/`*Final.pac` carries a name matching
*that* file's own character and suffix instead. **PAC's first entry is not
always raw `MiscData` either** — every `*Final.pac` (Final Smash
transformations) instead packs each entry's data as a nested `bres` (BRRES)
resource, and `FitPeachFinal.pac`'s second entry is a whole nested `ARC\0`
archive embedded inside another PAC archive's entry. See `pac.ksy`'s doc
block for the full breakdown.

**BFRES's pointers are self-relative to the field, not to any shared
base**, unlike BRRES (relative to the enclosing group) or BCH (relative to
the main header) — every offset's stored value is added to that offset
*field's own* file address. Getting this wrong the first time round produced
a `buffer_info.data_addr` that computed from `_io.pos` at the moment it was
*read* rather than from the field's fixed position, which happened to work
for the first buffer accessed in program order and silently pointed at the
wrong address for every other — caught only because a later cross-check
(`index_buffer.len_data == index_count * 2` on a real file) forced computing
the address a second, independent way and comparing. Fixed by threading an
explicit `base` parameter through every type with a self-relative pointer,
same fix this project's own `nw4c/` notes below already document for the
general "`_index` inside a `pos:` expression miscompiles" Kaitai/Python
pitfall — this was the same bug's less obvious sibling, `_io.pos` used
*inside an instance* rather than *inside a repeat*.

**NSBMD's model dictionary and shape dictionary use different bases for
their entries' stored offsets**, and it isn't a copy-paste inconsistency in
this definition — it matches the reference C exactly. The model
dictionary's one entry is relative to the `MDL0` block's own start, eight
bytes before the dictionary header that contains it; the shape dictionary's
entries are relative to the shape dictionary's own header address, no skew.
Both were confirmed by resolving the pointer each way and checking that it
lands on a real `MDL0` tag and a real `0x00100000` shape tag respectively,
not assumed from either format alone.

### Not yet covered

BCLYT, BCLAN, BCFNT, BNTX and CGFX/BCRES still have no definitions here
because there is still no real sample on this machine to check them
against — confirmed again this session with a fresh sweep (`mdfind` plus a
disc-image/CIA search) rather than reusing the earlier "no sample" finding
verbatim; nothing turned up. GFA (Good-Feel's `GFAC` container, Kirby's
Epic Yarn / Wario Land Shake It) and DARC (the 3DS "differential archive",
`darc` magic — Tomodachi Life's `romfs/layout/*.bin`) are in the same boat:
this project's own sibling repo validated both against a real disc/CIA
during its own development, but neither the WBFS/CIA nor an unpacked
extraction survives on this machine now, and `ctrtool` (present) has
nothing to extract without the original `.cia`. Writing any of the five
would mean shipping structure that has never been run against real data on
this side, which is the one thing every other definition in this
repository can claim. BFRES's Wii U flavour (version 3.x, big-endian) is
now covered above; the Switch flavour that reuses the same `FRES` magic
(version 9+, little-endian, a separate BNTX for textures) is a different
enough layout that it is treated as a distinct, still-uncovered format
rather than a variant of `bfres.ksy`.

That batch has since been written: `nw4r/brstm.ksy` (BRSTM/BFSTM/BCSTM),
`media/thp.ksy`, `media/hvqm4.ksy`, `media/rvid.ksy`, `media/moc3.ksy`,
`media/dpg.ksy` from mobipeg, and `system/wux.ksy`, `nitro/nds.ksy`,
`system/wad.ksy` from `wiimms-iso-tools-plus` — see the section below for
what each was checked against.

## Sync log (nintoolbox formats since 2026-10-08)

<!-- sync-log -->
- Found by parsing real Wii movies: V2 is width and height only, audio payload has no leading stream type, TL is three u4, and the keyframe index has no count prefix (all 202 distinct real files now parse).
- Found by running every magic-bearing definition over real disc dumps: nds_strm BOM bytes (71 files failed), htex GBIX flavour, sega_hspr Melt-packed form, bigf L2xx markers and non-zero tail bytes.
- Whole repo now compiles (1067 files, 0 errors). Real-file sweep: 90 parses over 42 formats. Fixes found by real files: byml (24-bit count endianness, root container, string tables), bflyt/bflan (Wii U byte order, u2 counts), ncer/ncgr/nclr (missing BOM and version), narc (u2 file count), gvr (little-endian chunk sizes), brawl_arc header size, iplsave (verified on a real save). Ten upstream files that never compiled (config, nwc24fl, tmds, mpr_*, accf_dlc_bitm, mobiclip*, etc.) repaired.
- simsvault was declared little endian but the vault is big endian; rewritten with the v3 type member table, class pointers, class and field chain, constraint records (synthetic vault parses to EOF). serz_geo gains display list and vertex array types; serz_tokens gains the R token.
- Aliases hegame and gncp replaced with real definitions (XOR layer round-trip tested). redspark rewritten from the extractor (stream and bank headers), sumo_cog models draw commands, tvser models string tokens; synthetic round-trips pass.
- Verified against real fixtures from nintoolbox/tests: baev (Tomodachi .baev: sizes chain to file size), brstm (RSTM header, file size matches), rwar (.rwav), nltex (.rlt), monster_sfx (Excite Truck .sfx: header + data = file size). Fixed baev (single section header + BFSI array) and brstm_stream field order; j3dbmt is now its own definition.
- alar2, ctxtext, darpack, fev, brstm_stream plus exact-name alias definitions (importing the layout that covers them) so every d2 name resolves; cod_geom and kromemdl gained display-list / strip types
- abc, asobo_vai, gcdsp_misc, gda, htex, kcs, momomessage, nds_sadl, rtex, rwar, sasrefpack, wiidsp_misc, wii_saveicon, loc, pikmin_seq, lua51_be, bphcl, sega_grd, sega_msb_ops, dcw
- Remaining d2 formats added (layout-level where nintoolbox documents one, container/header-level otherwise): baev, phive, nup, mph_sndfile, pikmin_mod, pikmin_jam, pikmin_teki, granny, cod_geom, lzmabrtex, cvm, dbreg, spbspeech, hca, aiffwav, msimawav, midi_render, mp2k, nxtext, wii_text_manifests, raw5a3, lcmpcm, rsf_g721, sega_melt, rhgroove, parc, kromemdl, redspark, glacier_mat, dspwrap, ealayer3, ertmaud, ertmtex, mssbnk, murafcmp, proteus_ast, petvet_wii, basaraui, ailive_lmc, mh2_strmanim
- sedb, criware/utf (generic @UTF table for AAX / CSB / ACB)
- No definition (converter/decoder-only or no stable byte layout in nintoolbox): aiffwav, msimawav, hca, midi_render, mp2k, nxtext, wii_text_manifests, raw5a3, lcmpcm, rsf_g721, sega_melt, lzmabrtex, phive, bphcl, baev, rhgroove, nup, mph, pikmin_mod/jam/seq/teki, granny, sedb, parc, cvm, dbreg, spbspeech, mh2_strmanim, murafcmp, mssbnk, proteus_ast, petvet_wii, basaraui, ailive_lmc, cod_geom, glacier_mat, kromemdl, redspark, dspwrap, ealayer3, ertmaud, ertmtex, aax, cricsb, capcomarc, dcw, sega_grd, igor_ggm/nav/xga (covered by igor_chkf)
- eaattrib, eaxa, eatpcm, imaginewiz, gwb
- ai00, ascsyn, avdict, btd, octowt, petzozzy, kss_wave, pikmin_blo, rifx, rw_clump, scribvec, mibdsp
- segapvr_png, smsgvr, sousound, spectrobes_hit, sptbank, txw, xabfsb, sega_msb, gnomz_ltex, bfevfl, tera, zeldabake, zelda_bbox, zelda_flnt, mcpk, unityfs, xbin, xlnk, tgaimg, txtcdec, dls, tvser
- pwkvm, racres, redballmus, retropak, rketdsp, rvli, rw_txd_gc, rwsd_single, rwsdsp, sceibank, seafsb
- octosec, ogl, onz, pangyapet, paon_d4, pbmpd, pixelpte, pixtpl, puzzler_lpz
- nds_rrds, nds_zsd, ngcsd, nffont, nltex, nlxwb, nodamemsf, nrr, ntcompress, nxa1, nxof, nxms, njm, ninjachunk, nifclassic
- mact, mee, mhsrt, midway_txt, momotex, monstersong, mthpstill, muranms, musx, musyx
- jaudiobaa, jaudio_aaf, krvglc, ktss, lclpool, lngtab, lracp, lyse, lmxbdb
- scumm_he, i3ds, idsp_ie, ifp_anct, igor_fbin, igor_chkf, igz, imaginewa2, imaginewsn, ish_isd
- gcaxmpb, gcub, gfx, gmf2, gno, gsnd, gsr, gvx, hbmmbd
- eabnk, ealoc, eamus, eashpg, eatext, eqimgset, ertmvox, ertm_resource, faafz, fbnd, fcmpftex
- capcomtex, capcomtres, ccfpk, chnktree, cmps, conan_str, cs12, dbttex, dcf, dctdict, dkapbig, dpgz, dspbnk, dspstr, ea_gfn, eaaems, eabank
- acbivt, ads_midway, afbfsb, agsc, apkf, apx, asurasfx, avdbl, batman_fmsb, bmsgtext, bobmp3, btftex, btxdlg, bwav, caf, capcaps
- pikmin_bx, pikmin_key, pikmin_pcr, glacier_gms, glacier_loc, glacier_prm, glacier_prp, glacier_whd, mh2_anim, mh2_col, mh2_grf, mh2_inst, mh2_wrld
- sega_res, sega_hmot, sega_hspr, sega_gro3, toshi_loc, toshi_text, toshi_trz, toshi_tso, torquedso, tim2, tlibtext
- txag, txg, uber, usm, vag, vetdata_edf, vt_worldtour, vtanim, wiiarcimg, wscshot, wtxid, sonic_gncp, sega_abda, sega_ghsl
- stp, serz_tokens, sumo_display_list; deeper upk, unityassets, spxogg, swfres, switch_opus, simsvault
- idd, fezc, hudson_pdt, kylotonn, kylotonn_chunks, nftr, gaftx, mosdata
- unityassets, spxogg, swfres, switch_opus, serz_geo, sumo_cog
- ubi_loc, sonic_xtb, ubi_ban, serz_tg, zsnd, wis, sygnus, upk, ubibao, simsvault, strtbl, stptext, vddbstr, ubisb
- smp, ssrt, vaps, ubiipk, vtb, wsbdsp
- vtdb2, wbk, wavebatch, wayforward_wave, wiiasset, sgcaudio, slam_chunks, sukebanevent, tdns, tgstex, wittex, sz00zlib, snhstream, umod_footer, sonic_bbina, sumosbn
- waf, waud, wiidir, wiiidarc, ws49pak, wsbl, wtmd, wtpak, wwb, wwisebnk, xar, xpac, ydsp, zap, wsistream
- tpkbres, tpx, twi, timg, txm, u8ctext, uocc, unitedata, vliblib, vbkdsp, v1b
- sfayyaf, slz, sntbank, sonicex, sonicone, stbltext, stme, sts, swd, tapsdat, tatepak, tdbtext, tdw, tdxs, tecmoad, tenchu_pack, terf
- re4_drs, re_off, rmhg, rspa, rtdp_vld, rsc0, rkv2, ref_chnk, rockstar_gxt, scribble_index, sdd, stormfront_seg, sega_abst, sega_glip, sega_gtpa, sega_mscr, s3t, platinum_rsp, rcchr, scf
- nitro/ntbg, sonic_one, pk03, popn_sen, luxor_ppk, pwk_bdg, rcb, pikmin_parm, pikmin_txe, pikmin_anm, pikmin_gst, pikmin_cam, pim, okami_t, pacs, piz_arc, pms_pac, rbin, octomania_secb
- midway_asf, midway_fnt, midway_pha, midway_sfx, midway_spr, midway_tim, midway_sec, mjbf_bft, msgp, nitro/nds_strm, nitro/nds_swav, nitro/nds_swar, nintendo_afc, nlcm, nlg_rlt, nlg_res, muramasa_nmsb, nitro/nds_hwas, ngcbm, mmpaq, mula_mtp, mt_arc, mtxz, neko_lzss, myspd, musdsp, muskrome, mrv_pbin_dpt
- jpi_index, kbbe, konami_vas, krome_tex, lang_str, lmp_tex, imagine_loc, mct_text, jdlz, kwa, mh2_mat, lz11_dat_tbl, kdsp, lipb_sync, lso_str, lxbd, mde1, mh2z, mh2_mls, ktm, jppak
- other/j3d_bck, j3d_bpk, j3d_brk, j3d_btp, hal_hps, hvt, sega_gts, imy, imagine_lz, iwi_img, jade_bf, hdpk, hal_ssm, imagine_msk, imagine_tan, imagine_wsp, imagine_cam, gvrs, ibz_zlib, iois_str, iswsdsp, iw_ff, igor_mkr
- dr_efa, pc_env0, etx, exibnk, geek_csa, gems_lang, gijoe_dfu, gos1, sega_gms, ralph_glob, gl_glob, gl_glob_names, studio_oz_gcsp, gcsw, ggx_archiver, eurocom_filelist, glacier_tex, flcg, ea_pcm_eat
- btsnd, k11_btx, carc, ccd, cc2_fpk, cd_bigfile, chf_pack, cpf_crs, csvt, dhgc, dkap_toc, dog_mpc, dt3, dbpf, capcom_ana, capcom_lpk, capcom_fpk, dpk, capcom_caps, ctx_tex, datl, dhlvl, csvd
- acx_hst, natsume_add_pac, criware/adx, alig_aig, bgib, jsystem_bfn, other/bcsv, ath_anm, necro_bmsg, bof_text, brawl_arc, astpcm, bct, beetex, betp_trace, btf_bundle, baao, bcab_chunks


---

## Contact

- Email: quatricsoftware@gmail.com
- Discord: https://discord.gg/GDsUqK498S
