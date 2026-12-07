meta:
  id: accf_dlc_bitm
  file-extension: bitm
  application: Animal Crossing City Folk (Let's Go to the City)
  endian: be
doc: |
  .bitm - a single downloadable item for Animal Crossing City Folk, 8192 bytes:
  item parameters, a fixed-size ASH0-compressed BRRES resource slot, and a
  trailing CRC-32.

  Source: this is NOT recovered from the retail game binary. It documents the
  format as read and written by ACDLC, the community DLC item editor/creator
  (Aurum's Mods). The distributed build ships no acdlc.py source - only a
  PyInstaller build - so this was recovered by extracting the bundled
  `bitm.py` module from the frozen app's PYZ archive and reading its Python
  3.10 bytecode. ACDLC treats the BRRES resource block as opaque: it never
  compresses or decompresses ASH0 itself, only carries the bytes through.

  ACDLC's own field names are kept here even where they read like offsets into
  a different, unpublished layout (`unk170`) - they are the tool's names, not
  ours.
  The record is the game's own item definition, dItem::BITM (0x18C bytes; the
  396-byte block below is it, the resource slot follows in the DLC slot). The
  cf-decomp project's d_item.hpp names every member and every bit, including
  the ones ACDLC never reads (most of which the game does read; only `_189_7`
  and the two padding bytes have no reader); each field's doc gives the BITM
  member and offset, and `item_params` has instances that decode the packed bits
  by those names. The decomp's field names for the same bytes differ from ACDLC's in
  places (ACDLC's `pattern_creator_town` is m_designCreatorFrom, its
  `generator_group` is m_from).

seq:
  - id: header
    type: item_header
  - id: jp_name
    type: fixed_name
  - id: en_name
    type: fixed_name
  - id: es_name
    type: fixed_name
  - id: fr_name
    type: fixed_name
    doc: NOA (North America) French.
  - id: en_name_noe
    type: fixed_name
    doc: NOE (Europe) English. ACDLC seeds this from the same default as `en_name`.
  - id: de_name
    type: fixed_name
  - id: it_name
    type: fixed_name
  - id: es_name_noe
    type: fixed_name
    doc: NOE (Europe) Spanish.
  - id: fr_name_noe
    type: fixed_name
    doc: NOE (Europe) French.
  - id: kr_name
    type: fixed_name
  - id: params
    type: item_params
  - id: resource_data
    size: 7792
    doc: |
      ASH0-compressed BRRES resource, zero-padded to this fixed size
      (`ASH0_SIZE`). Starts with the 4-byte magic "ASH0" when present. ACDLC
      recomputes `params.misc_properties_1`'s 0x20 bit from this magic every
      time it loads or saves a file, rather than trusting the stored bit -
      the two can disagree in a hand-edited file.
  - id: crc32
    type: u4
    doc: |
      CRC-32 (standard zlib polynomial 0xEDB88320) over every byte before this
      field - the 396-byte header+name+params block plus the 7792-byte resource
      slot. NOT seeded from zero: ACDLC starts the running checksum at the fixed
      value 0xFBDFEFE7 instead of the usual zlib default of 0, so this field
      cannot be verified with a generic `crc32(data)` call - the seed has to be
      supplied.
types:
  item_header:
    seq:
      - id: magic
        contents: "BITM"
      - id: price
        type: s4
        doc: Signed, despite always being a positive shop price in every file ACDLC produces.
      - id: item_id
        type: u2
        doc: BITM::m_baseId (0x08).
      - id: inventory_icon
        type: u2
        doc: BITM::m_icon (0x0A).
      - id: furniture_kind
        type: u2
        doc: BITM::m_ftrKind (0x0C).
      - id: clothing_id
        type: u2
        doc: |
          BITM +0x0E (`_E`, unnamed in the decomp). dItem::getNpcMsgBullfest passes it to
          infoBank_c::getNpcMsgBullfest, so it indexes npcMsgBullfest.bin, the 6-byte
          entries villagers' remarks about the item come from.
      - id: version
        type: u2
        doc: |
          Fixed at 0x1701. ACDLC hard-rejects (raises and refuses to load) any
          buffer whose version or magic doesn't match exactly, so no other
          version is known to exist.
  fixed_name:
    doc: |
      One localized item name, UTF-16BE, fixed 34-byte slot (17 code units).
      ACDLC decodes then strips NUL from both ends of the result - a name
      doesn't have to fill the slot, and any unused tail is zero-padded.
    seq:
      - id: text
        type: str
        size: 34
        encoding: UTF-16BE
  item_params:
    instances:
      kind:
        value: class_name
        enum: item_kind
        doc: BITM::m_kind, what sort of item it is (clothing, furniture, fish, ...).
      source:
        value: generator_group
        enum: item_source
        doc: BITM::m_from, where the item comes from (shops, events, ...).
      ftr_table:
        value: misc_properties_0 & 3
        enum: furniture_table
      edibility:
        value: (misc_properties_0 >> 2) & 3
        enum: edibility
      shown_in_catalog:
        value: (misc_properties_1 & 0x02) != 0
        doc: BITM::m_catalogStore.
      pro_design:
        value: (misc_properties_1 & 0x04) != 0
        doc: BITM::m_proDesign.
      accessory_flag:
        value: (misc_properties_1 & 0x08) != 0
        doc: |
          BITM `_187_3`, ACDLC's unconsumed 0x08. The decomp tests it on the accessory a
          player wears: hasAccHair358NoHat (together with having no Mii mask) and
          wearsAcc187 are conditions in the villagers' letter table (d_animal.cpp), so it
          marks accessories those letters react to.
      not_purchasable:
        value: (misc_properties_1 & 0x10) != 0
        doc: BITM::m_noPurchase; only applies to kinds whose kind.bin entry says so.
      has_resource:
        value: (misc_properties_1 & 0x20) != 0
        doc: BITM::m_hasRes.
      lamp_type:
        value: misc_properties_1 >> 6
        doc: BITM::m_ftrLamp; 0 is none.
      furniture_genre_a_bit0:
        value: (misc_properties_1 & 0x01) != 0
        doc: BITM::m_ftrGenreA0.
      furniture_genre_a_bit1:
        value: (misc_properties_2 & 0x80) != 0
        doc: BITM::m_ftrGenreA1.
      furniture_genre_b_bit0:
        value: (misc_properties_2 & 0x40) != 0
        doc: BITM::m_ftrGenreB0.
      furniture_genre_b_bit1:
        value: (misc_properties_2 & 0x20) != 0
        doc: BITM::m_ftrGenreB1.
      hra_wall_check:
        value: (misc_properties_2 & 0x10) != 0
        doc: BITM::m_hraWallCheck.
      hra_lucky_bonus:
        value: (misc_properties_2 & 0x08) != 0
        doc: BITM::m_hraLuckyBonus.
      blocks_side_hold:
        value: (misc_properties_2 & 0x04) != 0
        doc: |
          BITM `_188_2`, ACDLC's unconsumed 0x04. holdList_c::startHold (d_ftr.cpp) skips
          starting a hold on a furniture with this set when the hold is on its side
          (hold_c::mSide).
      pass_through:
        value: (misc_properties_2 & 0x02) != 0
        doc: BITM::m_ftrPassThru (ACDLC's is_disable_collision).
      switch_starts_off:
        value: (misc_properties_2 & 0x01) != 0
        doc: |
          BITM `_188_0`, ACDLC's unconsumed 0x01. daFTR_c::initSwitch starts the switch of
          an "appear" kind (or sync-disabled) furniture on unless this is set.
      furniture_height:
        value: 'unk170 < 128 ? unk170 : unk170 - 256'
        doc: BITM `_170` as the signed byte daFTR_c::getHeight returns.
      unknown_189_7:
        value: (misc_properties_3 & 0x80) != 0
        doc: BITM `_189_7`; nothing in the decomp or ACDLC reads it.
    seq:
      - id: class_name
        type: u1
        doc: BITM::m_kind (0x166); `kind` below names it.
      - id: dlc_slot
        type: u1
        doc: BITM::m_addItem (0x167).
      - id: drop_model
        type: u1
        doc: BITM::m_fgobj (0x168), the field object shown when the item is on the ground.
      - id: series_group
        type: u1
        doc: BITM::m_series (0x169), an index into series.bin (the decomp's name is the series itself).
      - id: generator_group
        type: u1
        doc: |
          BITM::m_from (0x16A), where the item comes from; `source` below names it. ACDLC
          defaults freshly created DLC items to 16 (a bare ItemParam defaults to 0).
      - id: flooring_sound
        type: u1
        doc: BITM::m_carpetSfx (0x16B), the carpet's ground attribute (what it sounds like).
      - id: clothing_set
        type: u1
        doc: BITM::m_fashion (0x16C), the fashion style of clothing.
      - id: pattern_creator_name
        type: u1
        doc: Despite the name, a single byte code - not a string. BITM::m_designCreatorName (0x16D).
      - id: pattern_creator_town
        type: u1
        doc: BITM::m_designCreatorFrom (0x16E).
      - id: catalog_scale
        type: u1
        doc: Defaults to 100 (percent) on a newly created item.
      - id: unk170
        type: u1
        doc: |
          Round-tripped by ACDLC but never interpreted by it. BITM +0x170 (`_170`): the
          decomp reads it as a signed byte in daFTR_c::getHeight, the furniture's height
          (see `furniture_height`).
      - id: furniture_function
        type: u1
        doc: BITM::m_ftrFunc (0x171), the furniture's behaviour.
      - id: instrument_type
        type: u1
        doc: BITM::m_ftrInstr (0x172).
      - id: sound_type
        type: u1
        doc: BITM::m_ftrSfx (0x173), the furniture's sound category.
      - id: fossil_group
        type: u1
        doc: BITM::m_fossil (0x174), the fossil set; 0 = none.
      - id: table_height
        type: u1
        doc: BITM::m_ftrHeight (0x175).
      - id: exclusive_version
        type: b4
        doc: BITM::m_region (0x176, high nibble), the regions the item is available in.
      - id: clothing_season
        type: b4
        doc: BITM::m_season (0x176, low nibble). Defaults to 4 on a newly created item.
      - id: hide_bone
        type: b4
        doc: Defaults to 10 on a newly created item.
      - id: clothing_style
        type: b4
        doc: Defaults to 10 on a newly created item.
      - id: paper_text_palette
        type: b4
      - id: pattern_palette
        type: b4
      - id: furniture_dimensions
        type: b4
      - id: furniture_color_1
        type: b4
      - id: furniture_color_2
        type: b4
      - id: furniture_type_1
        type: b4
      - id: furniture_type_2
        type: b4
        doc: Defaults to 5 on a newly created item.
      - id: grammar_noa_english_article_1
        type: b4
      - id: grammar_noa_english_article_2
        type: b4
      - id: grammar_noa_spanish_article_1
        type: b4
      - id: grammar_noa_spanish_article_2
        type: b4
      - id: grammar_noa_spanish_gender
        type: b4
      - id: grammar_noa_french_article_1
        type: b4
      - id: grammar_noa_french_article_2
        type: b4
      - id: grammar_noa_french_gender
        type: b4
      - id: grammar_noe_english_article_1
        type: b4
      - id: grammar_noe_english_article_2
        type: b4
      - id: grammar_german_article_1
        type: b4
      - id: grammar_german_article_2
        type: b4
      - id: grammar_german_gender
        type: b4
      - id: grammar_italian_article_1
        type: b4
      - id: grammar_italian_article_2
        type: b4
      - id: grammar_italian_gender
        type: b4
      - id: grammar_noe_spanish_article_1
        type: b4
      - id: grammar_noe_spanish_article_2
        type: b4
      - id: grammar_noe_spanish_gender
        type: b4
      - id: grammar_noe_french_article_1
        type: b4
      - id: grammar_noe_french_article_2
        type: b4
      - id: grammar_noe_french_gender
        type: b4
      - id: misc_properties_0
        type: b4
        doc: |
          Bit flags, English article/gender pairs above have no gender slot
          (English doesn't need one); every other language gets article_1,
          article_2 and gender. Bits here:
            0x1: is_table_like_furniture
            0x2: is_table_top_furniture
            0x4: is_normal_food
            0x8: is_special_food
          In the game these are two 2-bit fields, BITM::m_ftrTable (bits 1-0:
          0 none, 1 a table for items, 2 goes on a table) and BITM::m_edibility
          (bits 3-2: 0 none, 1 food, 2 an alternate eating action); see the
          `ftr_table` and `edibility` instances.
      - id: misc_properties_1
        type: u1
        doc: |
          Bit flags:
            0x01: low bit of furniture_genre_1 (see misc_properties_2 bit 0x80
                  for the other half - the pair is one-hot, not 2-bit binary:
                  neither bit set means genre 0, this bit alone means genre 1)
            0x02: is_show_in_catalog
            0x04: is_pro_design
            0x10: is_not_purchasable_via_catalog
            0x20: has_resource_file (recomputed from resource_data's ASH0 magic
                  on every load/save - see resource_data above)
            0xC0: lamp_type, a 2-bit value (shift right 6)
          Bit 0x08 has no consumer in ACDLC; in the decomp it is `_187_3`, read for
          worn accessories (see `accessory_flag`).
          The other bits are BITM::m_catalogStore (0x02), m_proDesign (0x04), m_noPurchase
          (0x10), m_hasRes (0x20), m_ftrLamp (0xC0) and the low genre bit m_ftrGenreA0 (0x01).
      - id: misc_properties_2
        type: u1
        doc: |
          Bit flags:
            0x02: is_disable_collision
            0x08: is_hra_lucky_item
            0x10: is_hra_subtract_wall_face
            0x20: furniture_genre_2 == 1 (paired one-hot with 0x40, same
                  scheme as furniture_genre_1)
            0x40: furniture_genre_2 == 2
            0x80: high half of furniture_genre_1 (see misc_properties_1 bit 0x01)
          Bits 0x01 and 0x04 have no consumer in ACDLC; the decomp reads them as `_188_0`
          (`switch_starts_off`) and `_188_2` (`blocks_side_hold`). 0x80 is m_ftrGenreA1, 0x40 m_ftrGenreB0, 0x20 m_ftrGenreB1,
          0x10 m_hraWallCheck, 0x08 m_hraLuckyBonus and 0x02 m_ftrPassThru.
      - id: misc_properties_3
        type: u1
        doc: |
          Round-tripped by ACDLC; no bit in it is ever read or written by name. This is BITM
          +0x189; only its top bit (0x80, `_189_7`) is a member in the decomp, and nothing
          there reads it.
      - id: reserved
        size: 2
        doc: Struct padding (Python format code `2x`), BITM +0x18A..0x18C; never read or written.
enums:
  item_kind:
    0: money
    1: wall
    2: carpet
    3: ftr
    4: cloth
    5: cap
    6: acc
    7: insect
    8: fish
    9: paper
    10: before_fossil
    11: fossil
    12: haniwa
    13: picture
    14: music
    15: fruit
    16: seed
    17: fake_picture_before
    18: fake_picture_after
    19: org_cloth
    20: org_umb
    21: org_cap
    22: org_wc
    23: org_easel
    24: ta_cloth
    25: seedling
    26: kabu
    27: bad_kabu
    28: rkabu
    29: rkabu_seed
    30: paint
    31: shell
    32: sold_out
    33: bottle_before
    34: bottle_after
    35: pitfall_seed
    36: pbox
    37: hand_letter
    38: paper_bag
    39: medicine
    40: dust
    41: none
    42: dummy
    43: egg_fake_before
    44: egg_fake_after
    45: egg_bingo_before
    46: egg_bingo_after
    47: knife_and_fork
    48: candy
    49: hanabi
    50: chocolate
    51: cracker
    52: catalog_only
    53: key
    54: mushroom
    55: timer
    56: umbrella
    57: flower
    58: fishingrod
    59: silver_fishingrod
    60: gold_fishingrod
    61: scoop
    62: silver_scoop
    63: gold_scoop
    64: axe
    65: silver_axe
    66: gold_axe
    67: watering
    68: silver_watering
    69: gold_watering
    70: net
    71: silver_net
    72: gold_net
    73: pachinko
    74: gold_pachinko
    75: silver_pachinko
    76: balloon
    77: syabon
    78: windmill
    79: credit_card
    80: lamp
    81: ufo_parts
    82: dsn_data_player
    83: dsn_data_ta
    84: dsn_data_flag
    85: dsn_data_seiichi
    86: mush_ftr
  item_source:
    0: group_abc
    1: group_abc_average
    2: group_abc_all
    3: group_a
    4: group_b
    5: group_c
    6: eye_catcher
    7: fox
    8: tailor
    9: present
    10: haniwa
    11: flower
    12: insect
    13: fish
    14: normal_fossil
    15: nice_fossil
    16: sp_present
    17: snow
    18: jonny
    19: fortune
    20: rakko
    21: picture
    22: original
    23: nouse
    24: donguri
    25: lost
    26: warasibe
    27: saving
    28: fishing
    29: fishing_sp
    30: bugcatching
    31: gardening
    32: grace
    33: rolan
    34: shell
    35: bed_default
    36: fox_picture
    37: forged
    38: happy_room
    39: point_change
    40: point_present
    41: after_forged
    42: limited1
    43: limited2
    44: none
    45: jingle
    46: setsubun
    47: hina
    48: kodomo
    49: tsukimi_jp
    50: tsukimi_eu
    51: tsukimi_kr
    52: groundhog
    53: earth_day
    54: labor_day
    55: columbus_day
    56: harvestmoon
    57: midsummer
    58: st_nicholas_day
    59: midwinter
    60: old_newyear
    61: planting_day
    62: masters_day
    63: tanabata
    64: newyear
    65: countdown
    66: harvestfestival
    67: halloween
    68: fireworks
    69: easter
    70: grace_spr
    71: grace_sum
    72: grace_aut
    73: grace_win
    74: carnival
    75: music_gokigen
    76: music_fukigen
    77: music_mattari
    78: music_blue
    79: music_unknown
    80: music_secret
    81: april_fool
    82: limited3
    83: limited4
    84: balloon
    85: grace_spr_fashion
    86: grace_sum_fashion
    87: grace_aut_fashion
    88: grace_win_fashion
    89: balloon_man
    90: mushroom
    91: music_hazure
  furniture_table:
    0: none
    1: item_table
    2: table_top
  edibility:
    0: none
    1: food
    2: special
