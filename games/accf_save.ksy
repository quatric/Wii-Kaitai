meta:
  id: accf_save
  title: Animal Crossing City Folk save (decrypted data.bin payload / rvforest.dat)
  application: "Animal Crossing: City Folk / Let's Go to the City (RUUx)"
  file-extension: dat
  endian: be
  encoding: UTF-16BE
doc: |
  The game's whole save as it sits inside data.bin once the Wii's SD/NAND wrapping (AES, the
  bk header and the file table) is removed: 0x40F340 bytes, the file the community calls
  rvforest.dat. Everything is big-endian; text is UTF-16BE, NUL-padded.

  Five CRC-32s (reflected, poly 0xEDB88320, final complement) guard it, each stored in the
  4 bytes just before the range it covers:
    * player CRC: one per player, at player + 0x1140, over player + 0x1144 .. 0x86E0, seed 0xFFFFFFFF
      (an untouched player slot's CRC is 0xE4A45761);
    * town CRC at 0x5EC60 over 0x5EC64 .. 0x735E0, seed 0xFFFFFFFF;
    * buildings CRC at 0x5EB04 over 0x5EB08 .. 0x5EC5A, seed 0x12141018;
    * extended CRC at 0x73600 over 0x73604 .. 0x20F320, seed 0xFFFFFFFF;
    * DLC CRC at 0x20F320 over the 256 DLC slots, seed 0x04201018.
  Each villager's model block also ends in its own CRC-32 (seed 0x04201018).

  Offsets come from ACToolkit for the Wii (quatric/actoolkit-wii), which edits real saves with
  them. The villager fields are cross-checked against DsPet's NPC_Tool 0.4b (2008), which
  addresses the same record (0x21B20 + slot * 0x3040, template at +0x1824). Regions not named
  here are left as raw bytes.
seq:
  - id: players
    type: player
    size: 0x86C0
    repeat: expr
    repeat-expr: 4
  - id: unknown_after_players
    size: 0x20
  - id: villagers
    type: villager
    size: 0x3040
    repeat: expr
    repeat-expr: 10
    doc: The town's 10 villager slots, 0x21B20 .. 0x3FDA0.
  - id: unknown_after_villagers
    size: 0x220
  - id: former_villagers
    type: villager
    size: 0x3040
    repeat: expr
    repeat-expr: 10
    doc: |
      Ten more villager records (0x3FFC0 .. 0x5E240) that NPC_Tool lists as slots 11-20,
      for villagers who moved away ("frozen", state 0x80). Unverified beyond NPC_Tool's reading.
  - id: rest
    size-eos: true
instances:
  gate_style:
    pos: 0x5EAE0
    type: u1
  buildings_crc:
    pos: 0x5EB04
    type: u4
  buildings:
    pos: 0x5EB0A
    type: map_pos
    repeat: expr
    repeat-expr: 35
    doc: Building coordinates; tile + 0x10 on each axis, (0, 0) = not placed.
  signs:
    pos: 0x5EB92
    type: map_pos
    repeat: expr
    repeat-expr: 100
  town_crc:
    pos: 0x5EC60
    type: u4
  donations:
    pos: 0x5EC7C
    type: u4
    doc: Bells donated to the town.
  stalk_market:
    pos: 0x63200
    type: stalk_market
  nook_style:
    pos: 0x630C3
    type: u1
    doc: Nook's store level 0-3 (mirrored at 0x630C7).
  nook_items:
    pos: 0x630C8
    type: u4
    repeat: expr
    repeat-expr: 36
    doc: Item code in the top half of each word; 0xFFF1 = empty.
  native_fruit:
    pos: 0x683C2
    type: u2
    doc: 0x9000 | fruit << 2 (0 apple, 1 cherry, 2 pear, 3 peach, 4 orange).
  acres:
    pos: 0x68414
    type: u2
    repeat: expr
    repeat-expr: 49
    doc: 7x7 acre ids, row by row.
  town_items:
    pos: 0x68476
    type: u2
    repeat: expr
    repeat-expr: 6400
    doc: |
      80x80 tiles of the 5x5 inner acres, acre-major: index =
      ((y / 16) * 5 + x / 16) * 256 + (y % 16) * 16 + x % 16. 0xFFF1 = nothing.
  buried:
    pos: 0x6B676
    size: 800
    doc: One bit per town tile, same order as town_items.
  grass_wear:
    pos: 0x6BCB6
    size: 6400
    doc: |
      Wear per tile, tiled inside each acre: acre * 256 + ((ly / 4) * 2 + lx / 8) * 32 +
      (ly % 4) * 8 + lx % 8.
  grass_type:
    pos: 0x6D5B7
    type: u1
  houses:
    pos: 0x6DE6C
    type: house
    size: 0x15C0
    repeat: expr
    repeat-expr: 4
  lost_and_found:
    pos: 0x72DDA
    type: u2
    repeat: expr
    repeat-expr: 12
  recycle_bin:
    pos: 0x72DF2
    type: u2
    repeat: expr
    repeat-expr: 12
  museum:
    pos: 0x7352A
    size: 0xB6
    doc: Donation flags; layout as ACToolkit reads it, not split further here.
  extended_crc:
    pos: 0x73600
    type: u4
  drawers:
    pos: 0x1F3038
    type: u2
    repeat: expr
    repeat-expr: 640
    doc: The players' 160-slot dressers, 0x140 bytes each (the game treats them as one pool).
  dlc_crc:
    pos: 0x20F320
    type: u4
  dlc_slots:
    pos: 0x20F324
    size: 0x2000
    repeat: expr
    repeat-expr: 256
    doc: |
      Wi-Fi/Nintendo Channel item gifts. A used slot starts with 0x1701 and holds an ASH0-
      compressed item (0x1E70 bytes); see accf_dlc_bitm.ksy for the item itself.
types:
  map_pos:
    seq:
      - id: x
        type: u1
      - id: y
        type: u1
  player:
    doc: 0x86C0 bytes from 0 + n * 0x86C0.
    instances:
      crc:
        pos: 0x1140
        type: u4
      wallet:
        pos: 0x1154
        type: u4
        doc: Bells on hand, 0-99999.
      bank:
        pos: 0x115C
        type: u4
      patterns:
        pos: 0x1160
        type: pattern
        size: 0x880
        repeat: expr
        repeat-expr: 8
      letters:
        pos: 0x56E0
        type: letter
        size: 0x390
        repeat: expr
        repeat-expr: 10
      town_name:
        pos: 0x7EE4
        type: str
        size: 16
      player_name:
        pos: 0x7EFA
        type: str
        size: 16
      pockets:
        pos: 0x7F42
        type: u2
        repeat: expr
        repeat-expr: 15
      points:
        pos: 0x7FC0
        type: u2
        doc: Bell Points (Nook Points).
      face:
        pos: 0x840A
        type: u1
      hair:
        pos: 0x840B
        type: u1
      hair_color:
        pos: 0x840C
        type: u1
      tan:
        pos: 0x8416
        type: u1
      hat:
        pos: 0x8418
        type: u2
      catalog:
        pos: 0x841A
        size: 0x21A
        doc: One bit per item code from 0x9000 in steps of 4.
      emotions:
        pos: 0x8634
        type: u1
        repeat: expr
        repeat-expr: 4
  pattern:
    doc: |
      0x880 bytes. 32x32 4-bit pixels stored four times (0x200 each, the game reads the first);
      nibble n shows palette colour max(n - 1, 0).
    seq:
      - id: pixels
        size: 0x200
      - id: pixel_copies
        size: 0x600
      - id: unknown_800
        size: 0x22
      - id: town_name
        type: str
        size: 0x16
      - id: creator
        type: str
        size: 0x14
      - id: title
        type: str
        size: 0x20
      - id: unknown_86c
        size: 3
      - id: palette
        type: u1
        doc: One of 16 fixed palettes.
      - id: unknown_870
        size: 0x10
  letter:
    seq:
      - id: unknown_000
        size: 8
      - id: attached_item
        type: u2
      - id: unknown_00a
        size: 0xE6
      - id: sender
        type: str
        size: 16
      - id: unknown_100
        size: 0x8E
      - id: header
        type: str
        size: 0x42
      - id: body
        type: str
        size: 0x1C0
  villager:
    doc: 0x3040 bytes; the identity template (pack.bin entry layout) starts at +0x1824.
    seq:
      - id: model
        size: 0x1820
        doc: |
          LZ77-compressed BRRES of the villager's textures and palettes; byte 0 is 0 while
          the villager is "moving in" (the game rebuilds it from the id).
      - id: model_crc
        type: u4
      - id: npc_id
        type: u2
      - id: default_shirt
        type: u2
      - id: default_flooring
        type: u2
      - id: default_wallpaper
        type: u2
      - id: umbrella
        type: u2
      - id: furniture
        type: u2
        repeat: expr
        repeat-expr: 10
      - id: kk_song
        type: u2
      - id: unknown_1844
        size: 2
      - id: names
        type: str
        size: 18
        repeat: expr
        repeat-expr: 8
        doc: JPN, US, GER, ITA, FRA, SPA, UK, then one unused (9 UTF-16 chars each).
      - id: catchphrases
        type: str
        size: 22
        repeat: expr
        repeat-expr: 10
      - id: unknown_19b2
        type: u1
      - id: birthday_month
        type: u1
      - id: birthday_day
        type: u1
      - id: tail
        size: 7
        doc: Favourites, personality nibble, starter flag (as pack.bin carries them).
      - id: unknown_19bc
        size: 0x8BC
      - id: names_copy
        type: str
        size: 18
        repeat: expr
        repeat-expr: 8
        doc: A second copy of the names, kept in step on rename.
      - id: npc_id_copy
        type: u2
      - id: personality
        type: u1
        doc: 0 lazy, 1 jock, 2 cranky, 3 normal, 4 peppy, 5 snooty.
      - id: unknown_230b
        size: 0xCEF
      - id: current_shirt
        type: u2
        doc: What the villager is wearing (0x2FFA); default_shirt is only the pack default.
      - id: gifts
        type: u2
        repeat: expr
        repeat-expr: 3
        doc: Furniture gifted by players; 0xFFF1 = empty.
      - id: unknown_3002
        size: 2
      - id: current_wallpaper
        type: u2
      - id: current_flooring
        type: u2
      - id: unknown_3008
        size: 0x28
      - id: state
        type: u1
        enum: villager_state
      - id: unknown_3031
        size: 2
      - id: unused_marker_1
        type: u1
        doc: 3 together with unused_marker_2 = 4 marks a never-used slot.
      - id: unused_marker_2
        type: u1
      - id: unknown_3035
        size: 0xB
  house:
    doc: |
      0x15C0 bytes. Six rooms: floor f is at f * 0x458 and holds two 16x16 halves 0x200 apart
      (room = f * 2 + half), 256 item codes each.
    seq:
      - id: floors
        type: house_floor
        size: 0x458
        repeat: expr
        repeat-expr: 3
      - id: unknown_d08
        size-eos: true
  house_floor:
    seq:
      - id: halves
        type: u2
        repeat: expr
        repeat-expr: 512
        doc: Room f * 2 is the first 256 item codes, room f * 2 + 1 the next 256.
      - id: unknown_400
        size-eos: true
  stalk_market:
    seq:
      - id: buy_price
        type: u4
      - id: sell_prices
        type: u4
        repeat: expr
        repeat-expr: 14
        doc: Monday-Saturday, AM and PM.
      - id: pattern
        type: u4
        doc: Price trend 0-3.
enums:
  villager_state:
    0x00: living
    0x80: frozen
    0xC0: just_moved_in
