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

  The save is the game's own dSaveData_c: a 0x20 dSaveCheck_c header, four dPrivateData_c
  players (0x86C0 each) from 0x20, the villagers from 0x21B20 and the dSaveTown_c fields after
  them. `players` below starts at 0 so every player offset in it is the decomp's dPrivateData_c
  offset + 0x20, and the last 0x20 bytes of a dPrivateData_c (the house size, cafe counts and
  the like, 0x86A6 .. 0x86C0) sit at the start of the next slot (or in `unknown_after_players`).
  Names, sizes and meanings of the newer fields come from the cf-decomp project's headers
  (dPrivateData_c, dAnimal_c, dSaveTown_c, dMail_c).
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
  town_flag_design:
    pos: 0x5E260
    type: pattern
    size: 0x880
    doc: The town flag (dSaveBuilding_c::mTownFlag), a pattern like a player's.
  gate_style:
    pos: 0x5EAE0
    type: u1
    doc: 0 .. 2 (dSaveBuilding_c::mGateType).
  house_variant:
    pos: 0x5EB00
    type: u1
    doc: 0 .. 4, how the villagers' houses look (dSaveBuilding_c::mHouseVariant).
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
    type: s4
    doc: Bells donated to the town for public works (dSaveTown_c::mPublicWorksBells).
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
  perfect_days:
    pos: 0x683C6
    type: s1
    doc: Days the town has been rated perfect (dSaveTownInfo_c::mPerfectDays); -1 = not perfect.
  town_land_id:
    pos: 0x683FE
    type: land_id
    doc: This town's id and name (dSaveTown_c::mLandID).
  able_sisters_items:
    pos: 0x63080
    type: u4
    repeat: expr
    repeat-expr: 14
    doc: Able Sisters' stock (dSaveShops_c + 0x4400), laid out like nook_items.
  redd_items:
    pos: 0x6318C
    type: u4
    repeat: expr
    repeat-expr: 3
    doc: Crazy Redd's stock (dSaveShops_c + 0x450C).
  gracie_items:
    pos: 0x631A0
    type: u4
    repeat: expr
    repeat-expr: 23
    doc: GracieGrace's stock (dSaveShops_c + 0x4520).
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
    type: museum
  town_flags:
    pos: 0x735C3
    size: 8
    doc: |
      64 town flags (dSaveTown_c::mFlags): flag n is byte n / 8, bit n % 8 counting from the
      low bit, as dSaveTown_c::isFlag reads it. The ones the decomp names are in the
      town_flag enum.
  public_works_days:
    pos: 0x735CB
    type: u1
    doc: Days left in the public works vote; 0xFF = no vote.
  new_construction:
    pos: 0x735CC
    type: u1
    doc: NEW_CONSTRUCTION_* (what the town is building next).
  new_construction_block_x:
    pos: 0x735CD
    type: s1
  new_construction_block_z:
    pos: 0x735CE
    type: s1
  town_last_day:
    pos: 0x68372
    type: u8
    doc: dSaveTownInfo_c::mLastDay, a dTimeStamp_c (OSTime ticks, 0x7FFFFFFFFFFFFFFF = none) of the last day change (6:00 of that game day).
  egg_player:
    pos: 0x6837A
    type: personal_id
    doc: dSaveTownInfo_c::mEggPlayer, Bunny Day - the player credited with the found eggs.
  money_tree_dates:
    pos: 0x683A6
    type: ymd
    repeat: expr
    repeat-expr: 4
    doc: dSaveTownInfo_c::mMoneyTreeDates, the day each player last had the money tree chance. The game compares it with today (canRollMoneyTree), so clearing it gives the chance back.
  town_event_day:
    pos: 0x683B6
    type: ymd
    doc: dSaveTownInfo_c::mEventDay, the last day dFgMngProc_c::procDay handled.
  end_events:
    pos: 0x683BA
    type: u2
    repeat: expr
    repeat-expr: 4
    doc: dSaveTownInfo_c::mEndEvents, EVENT_* ids to end at the next day change; 0xFFFF = empty slot.
  lamp_date_month:
    pos: 0x683C4
    type: u1
    doc: dSaveTownInfo_c::mLampDate month (dMD_c); month 12 with day 0 = no lamp. Wisp's lamp day.
  lamp_date_day:
    pos: 0x683C5
    type: u1
  time_offset:
    pos: 0x632E0
    type: s8
    doc: dSaveTimeOffset_c::mOffset, the game clock's offset from the console clock in OSTime ticks (60.75 MHz on a Wii). dTime_c::sOffset is loaded from here.
  time_offset_flags:
    pos: 0x632E8
    type: u1
    doc: dSaveTimeOffset_c flags - bit 0 adjusted, bit 1 changed, bit 2 changed2 (the decomp declares them MSB-first after 5 padding bits).
  week_offset:
    pos: 0x735B7
    type: s8
    doc: dSvWeek::Week_c::mOffset, the clock offset when the week was last updated (unaligned).
  week_number:
    pos: 0x735BF
    type: s2
    doc: dSvWeek::Week_c::mWeek, weeks since the Monday before 2000-01-01; -1 = none.
  week_time_changed:
    pos: 0x735C1
    type: u1
    doc: dSvWeek::Week_c::mTimeChanged, the clock offset changed during this week.
  visitor_week_start:
    pos: 0x683C8
    type: u8
    doc: dSaveVisitorNpc_c::mWeekStart, 6:00 on this week's Monday (OSTime ticks).
  visitor_event_day:
    pos: 0x683D0
    type: u8
    doc: dSaveVisitorNpc_c::mEventDay, a weekend day picked at random (needs town flag 0x15), or none.
  visitors:
    pos: 0x683D8
    type: u1
    enum: visitor
    repeat: expr
    repeat-expr: 7
    doc: dSaveVisitorNpc_c::mDays, what comes to town on each weekday, Sunday first.
  bug_off:
    pos: 0x634F0
    size: 0x200
    type: tourney
    doc: dBugOff_c, the Bug-Off standings (score + insect).
  fishing_tourney:
    pos: 0x632F0
    size: 0x200
    type: tourney
    doc: dEvFishing_c, the fishing tourney standings (size in tenths of an inch + fish).
  activity:
    pos: 0x5EC64
    size: 0x18
    type: activity
    doc: dSvActivity_c, this town's jinx and the day's jinx results.
  model_room:
    pos: 0x636F0
    size: 0x54C
    type: model_room
    doc: dSvMdlRm_c, the HRA's model room of the month.
  auction:
    pos: 0x63C40
    size: 0x488
    type: auction
    doc: dSvAuc_c, the auction house.
  villager_move:
    pos: 0x640C8
    size: 0x2674
    type: villager_move
    doc: dSvVillagerMove::Info_c, this town's news for its friends. The same record is what a WiiConnect24 town message carries after the four player ids.
  npc_spot_a:
    pos: 0x6673C
    size: 5
    type: npc_spot_a
  npc_spot_b:
    pos: 0x66741
    size: 4
    type: npc_spot_b
  harvest_spot:
    pos: 0x66745
    size: 4
    type: harvest_spot
  other_towns:
    pos: 0x6674A
    size: 0x106
    type: other_town
    repeat: expr
    repeat-expr: 4
    doc: dSaveOtherTown_c, the friends' towns this town knows about.
  notice_board:
    pos: 0x66B62
    size: 0x1810
    type: notice_board
    doc: dNoticeBoard_c, the bulletin board.
  snowmen:
    pos: 0x683E0
    size: 8
    type: snowman
    repeat: expr
    repeat-expr: 3
    doc: dSvDateEvent::Event_c, the town's snowmen (d_a_snowman).
  daily_date:
    pos: 0x683F8
    type: ymd
    doc: dSvDaily::Daily_c mDate.
  daily_value:
    pos: 0x683FC
    type: u1
    doc: dSvDaily::Daily_c mValue.
  friend_player:
    pos: 0x72CC2
    type: personal_id
    doc: A random player of a friend town (d_wifi receiveTown), also Gracie's fashionista.
  gulliver_helper:
    pos: 0x72CEE
    type: personal_id
    doc: The player who brought Gulliver his spaceship part; cleared by clearTown.
  town_list:
    pos: 0x72D1A
    size: 0x18
    type: town_list_entry
    repeat: expr
    repeat-expr: 8
    doc: dSvTownList::List_c, other towns and their jinxes.
  star_signs:
    pos: 0x72E0A
    size: 0x6E
    type: star_sign
    repeat: expr
    repeat-expr: 16
    doc: dSvStarSign::List_c, the town's constellations.
  star_signs_new:
    pos: 0x734EA
    type: u2
    repeat: expr
    repeat-expr: 4
    doc: Per player, a bit for each constellation (1 << index) not seen yet.
  town_host:
    pos: 0x734F2
    size: 0x2E
    doc: dPrivateHost_c, copied to and from the player's mHost (a visit with another player). Layout unmapped.
  item_version:
    pos: 0x73520
    type: u2
    doc: dItem::BITM version, checked by isExtraGood.
  save_time:
    pos: 0x73522
    type: u8
    doc: dTimeStamp_c, the time of the last save (prepareSave). Later than now means the clock went back.
  daily_rand:
    pos: 0x735AE
    type: u1
    doc: dSvDailyRand::Rand_c, a value 0..3 chosen daily; 4 = none yet.
  item_rarity_order:
    pos: 0x735AF
    size: 8
    doc: dItem::dSaveItemRarity_c mOrder.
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
  land_id:
    doc: dLandID_c, a town's id and name (0x16 bytes).
    seq:
      - id: id
        type: u2
        doc: Bit 15 is set on real ids.
      - id: name
        type: str
        size: 18
      - id: region
        type: u1
      - id: unknown_15
        type: u1
  player_id:
    doc: dPlayerID_c (0x16 bytes).
    seq:
      - id: id
        type: u2
      - id: name
        type: str
        size: 18
      - id: gender
        type: u1
        doc: 0 male, 1 female, 2 other (GENDER_*).
      - id: unknown_15
        type: u1
  personal_id:
    doc: dPersonalID_c (0x2C bytes), a player and the town it lives in.
    seq:
      - id: land
        type: land_id
      - id: player
        type: player_id
  ymd:
    seq:
      - id: year
        type: u2
      - id: month
        type: u1
      - id: day
        type: u1
  hra_info:
    doc: dPrivateHRAInfo_c, the player's Happy Room Academy record (0x10 bytes).
    seq:
      - id: rating_date
        type: ymd
        doc: The last rating.
      - id: model_room_date
        type: ymd
        doc: The last model room month handled.
      - id: last_score
        type: u4
        doc: The last rating's points.
      - id: last_remark
        type: u1
      - id: last_series
        type: u1
      - id: padding
        size: 2
  museum:
    doc: |
      dMuseum_c (0x74 bytes) and the town tune and weekly data after it (to 0xB6). Each item is a
      4-bit donor: 0 not donated, 1 .. 4 the player who donated it, 5 a departed player.
    seq:
      - id: fossils
        size: 30
        doc: 58 nibbles, the high nibble first.
      - id: fish
        size: 33
        doc: 64 nibbles.
      - id: insects
        size: 33
        doc: 64 nibbles.
      - id: paintings
        size: 12
        doc: 23 nibbles.
      - id: unknown_6c
        size: 8
      - id: village_melody
        size: 16
        doc: dSaveMelody_c, the town tune (0x7359E).
      - id: unknown_84
        size: 0x32
        doc: Daily random, item rarity and the game week (dSvDailyRand_c, dSaveItemRarity_c, dSvWeek_c).
  anm_personal_id:
    doc: dAnmPersonalID_c (0xC0 bytes), a villager's identity as an event entry.
    seq:
      - id: land
        type: land_id
      - id: land2
        type: land_id
      - id: names
        type: str
        size: 18
        repeat: expr
        repeat-expr: 8
        doc: One name per region (REGION_NUM = 8, 9 wide chars each).
      - id: npc_index
        type: u2
      - id: looks
        type: u1
        doc: Personality.
      - id: pad
        size: 1
  tourney:
    doc: |
      dBugOff_c and dEvFishing_c, 0x200 bytes each. Place 0 is the leader, 1 the runner-up. A villager entry has an empty
      player, a player entry an empty animal. The score is the bug-off score, or the fish length in tenths of an inch
      for the fishing tourney. Their tails differ: the Bug-Off has items at 0x1F8 and flags at 0x1FC, the fishing tourney
      has the event fish at 0x1F8, the caught fish at 0x1FA and the flags at 0x1FE.
    seq:
      - id: cursor
        type: u8
        doc: How far villager entries are simulated; none = no event.
      - id: start
        type: u8
      - id: end
        type: u8
      - id: players
        type: personal_id
        repeat: expr
        repeat-expr: 2
      - id: animals
        type: anm_personal_id
        repeat: expr
        repeat-expr: 2
      - id: scores
        type: s4
        repeat: expr
        repeat-expr: 2
      - id: tail
        size: 8
  jinx:
    doc: dSaveJinx_c (2 bytes).
    seq:
      - id: kind
        type: b4
        doc: dJinxCondition_e.
      - id: outcome
        type: b4
        doc: dJinxOutcome_e.
      - id: value
        type: u1
        doc: A count for the weeding and flower conditions, or the bug or fish id.
  activity_result:
    seq:
      - id: outcomes
        type: u2
        doc: A bit per dJinxOutcome_e.
      - id: friendship_players
        type: u1
        doc: A bit per player.
      - id: money_players
        type: u1
  activity:
    doc: dSvActivity_c (0x18 bytes).
    seq:
      - id: drop_date
        type: ymd
        doc: When the drop-items outcome came true; lasts a week.
      - id: jinx_year
        type: s4
        doc: The jinx's year; -1 = none.
      - id: pending
        type: activity_result
        doc: Fulfilled before today's day change ran.
      - id: today
        type: activity_result
        doc: Applied by the next day change.
      - id: active
        type: u2
        doc: Outcomes in effect, a bit per dJinxOutcome_e.
      - id: town_jinx
        type: jinx
      - id: jinx_month
        type: u1
      - id: money_players
        type: u1
        doc: Players for whom the money outcome is in effect.
      - id: pad
        size: 2
  model_room:
    doc: dSvMdlRm_c (0x54C bytes). The first 0x458 bytes are the room itself and are not mapped here.
    seq:
      - id: room
        size: 0x458
      - id: player
        type: personal_id
      - id: animal
        type: anm_personal_id
      - id: score
        type: s4
      - id: room_type
        type: u1
        doc: 1 villager room; for player rooms 1 or 2 for the side rooms, otherwise the house size.
      - id: theme
        type: u1
      - id: flags
        type: u1
        doc: MODEL_ROOM_*.
      - id: pad
        size: 1
  auction_item:
    doc: dSvAucItem_c (0x78 bytes).
    seq:
      - id: item
        type: u2
      - id: sold
        type: s1
      - id: sent_results
        type: s1
        doc: A bit per player.
      - id: seller
        type: personal_id
      - id: min_price
        type: s4
      - id: bids
        type: s4
        repeat: expr
        repeat-expr: 4
      - id: high_bid
        type: s4
      - id: high_bidder
        type: personal_id
      - id: day
        type: u2
        doc: getToday() when it was listed.
      - id: pad
        size: 2
  auction:
    doc: dSvAuc_c (0x488 bytes).
    seq:
      - id: items
        type: auction_item
        repeat: expr
        repeat-expr: 9
      - id: senders
        type: u8
        repeat: expr
        repeat-expr: 9
        doc: The WiiConnect24 id of the sender of a listing from another town.
      - id: day
        type: s4
      - id: day_type
        type: u1
      - id: pad
        size: 3
  villager_move:
    doc: dSvVillagerMove::Info_c (0x2674 bytes).
    seq:
      - id: version
        type: u1
        doc: VILLAGER_MOVE_VERSION; a received one must match.
      - id: flags
        type: u1
        doc: The parts the receiver takes over.
      - id: outfit
        size: 0xC
        doc: dOutfit_c.
      - id: player_bits
        type: u1
      - id: catherine_player
        type: s1
        doc: -1 = none.
      - id: catherine_category
        type: s1
      - id: catherine_sub
        type: s1
      - id: player_category
        type: s1
        repeat: expr
        repeat-expr: 4
      - id: player_sub
        type: s1
        repeat: expr
        repeat-expr: 4
      - id: player_value
        type: u1
        repeat: expr
        repeat-expr: 4
      - id: other_town
        size: 0x106
        type: other_town
        doc: This town as another town sees it.
      - id: jinx
        type: jinx
      - id: public_works_days
        type: u1
        doc: Days left to tell about the newest public work.
      - id: pad
        size: 1
      - id: model_room_candidate
        size: 0x54C
        type: model_room
        doc: The HRA's next model room (dHR::selectModelRooms).
      - id: dl_item
        size: 0x2000
        doc: dSaveDLItem_c, a downloadable item the receiver may take over. The last 4 bytes are its checksum.
  other_town:
    doc: dSaveOtherTown_c (0x106 bytes; struct copies skip the byte at 0x105).
    seq:
      - id: land
        type: land_id
      - id: player
        type: personal_id
      - id: villager
        type: anm_personal_id
        doc: One of its villagers.
      - id: impression
        type: u1
        doc: Below 0x31, shown as STR_Impress + 1.
      - id: assessment
        type: u1
        doc: The town assessment; 4 after init.
      - id: bits
        type: u1
        doc: Declared MSB first - bit 7 valid, bits 6-5 shop stage, bit 4 bridge, 3 fountain, 2 windmill, 1 lighthouse.
      - id: pad
        size: 1
  notice:
    doc: dNoticeData_c (0x19A bytes).
    seq:
      - id: sender
        type: str
        size: 18
      - id: text
        type: str
        size: 0x182
      - id: date
        type: ymd
      - id: flags
        type: u2
        doc: 1 valid, 2 << player read by that player, 0x20 unknown.
  notice_board:
    doc: dNoticeBoard_c (0x1810 bytes).
    seq:
      - id: time
        type: u8
        doc: dTimeStamp_c.
      - id: notices
        type: notice
        repeat: expr
        repeat-expr: 15
      - id: head
        type: u1
      - id: pad
        size: 1
  snowman:
    doc: dSvDateEvent::Event_c.
    seq:
      - id: date
        type: ymd
      - id: scale1
        type: u1
        doc: (scale - 0.5) clamped to 0..0.75, as 0..255.
      - id: scale2
        type: u1
      - id: valid
        type: u1
      - id: pad
        size: 1
  town_list_entry:
    doc: dSvTownList::Entry_c.
    seq:
      - id: land
        type: land_id
      - id: jinx
        type: jinx
  star_sign:
    doc: dSvStarSign::Sign_c (0x6E bytes).
    seq:
      - id: owner
        type: personal_id
      - id: lines
        type: u2
        repeat: expr
        repeat-expr: 16
        doc: Constellation segments; the decomp's SIGN_LINE_NONE marks an unused one.
      - id: name
        type: str
        size: 34
  npc_spot_a:
    doc: dSvNpcPos::KindPos_c.
    seq:
      - id: unit_x
        type: u1
      - id: unit_z
        type: u1
      - id: kind
        type: u1
      - id: flag
        type: u1
      - id: valid
        type: u1
  npc_spot_b:
    doc: dSvNpcPos::Pos_c.
    seq:
      - id: unit_x
        type: u1
      - id: unit_z
        type: u1
      - id: valid
        type: u1
      - id: flag
        type: u1
  harvest_spot:
    doc: dSvNpcPos::SidePos_c, the Harvest Festival spot.
    seq:
      - id: unit_x
        type: u1
      - id: unit_z
        type: u1
      - id: flags
        type: u1
        doc: Declared MSB first - bit 7 event flag, bit 6 valid.
      - id: side
        type: u1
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
      hra_info:
        pos: 0x1144
        type: hra_info
        doc: dPrivateHRAInfo_c.
      wallet:
        pos: 0x1154
        type: s4
        doc: Bells on hand, 0-99999 (dPrivateData_c::mBells).
      debt:
        pos: 0x1158
        type: s4
        doc: What the player owes Tom Nook (mDebt).
      bank:
        pos: 0x115C
        type: s4
        doc: Post Office savings, 0-999999999 (mSavings).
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
        doc: Anchored 10 bytes before the letters (see `mails`); the attached_item offset here is the previous letter's present.
      mails:
        pos: 0x56EA
        type: mail
        size: 0x390
        repeat: expr
        repeat-expr: 10
        doc: The ten letters in their true layout (dPrivateData_c::mLetters).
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
        doc: Bell Points (Nook Points) on hand (mNookPoints).
      points_lifetime:
        pos: 0x7FC2
        type: u2
        doc: Points earned in total (mNookPointsLifetime); sets Nook's rank.
      points_best:
        pos: 0x7FC4
        type: u2
        doc: Highest balance reached (mNookPointsMax).
      villager_daily_bits:
        pos: 0x7FC6
        type: u2
        doc: One bit per villager, cleared daily.
      personal_id:
        pos: 0x7EE2
        type: personal_id
        doc: This player's dPersonalID_c, the town it belongs to and the player's own id, name and gender.
      equipment:
        pos: 0x7F3A
        size: 8
        doc: dEquip_c, what the player is wearing and holding.
      outfits:
        pos: 0x7F60
        size: 0xC
        repeat: expr
        repeat-expr: 8
        doc: The 8 saved outfits (dOutfit_c).
      birthday_month:
        pos: 0x8406
        type: u1
      birthday_day:
        pos: 0x8407
        type: u1
      face:
        pos: 0x840A
        type: u1
      hair:
        pos: 0x840B
        type: u1
      hair_color:
        pos: 0x840C
        type: u1
      mii_id:
        pos: 0x840D
        size: 8
        doc: The Mii's create id (dMiiCreateID_c).
      mii_mask:
        pos: 0x8415
        type: u1
        doc: Non-zero while a Mii mask is worn.
      shoe_color:
        pos: 0x8416
        type: u1
      shoe_kind:
        pos: 0x8417
        type: u1
        doc: 0 = no shoes.
      tan:
        pos: 0x8418
        type: u1
        doc: 0 .. 15; the tan level the game draws is tan >> 1 (0 .. 7). It fades by one a day.
      fortune:
        pos: 0x8419
        type: u1
        doc: Today's fortune (dFortune_e), reset daily.
      catalog:
        pos: 0x841A
        size: 0x21A
        doc: One bit per item code from 0x9000 in steps of 4.
      emotions:
        pos: 0x8634
        type: u1
        repeat: expr
        repeat-expr: 4
      bank_stamp:
        pos: 0x8638
        size: 8
        doc: dTimeStamp_c, the bank account's anniversary.
      fortune_week:
        pos: 0x8640
        size: 8
        doc: dTimeStamp_c, the fortune teller's last week.
      days_away:
        pos: 0x8648
        type: s4
        doc: Days since the player last played.
      pending_interest:
        pos: 0x864C
        type: s4
        doc: Interest not yet paid into the savings.
      days_passed:
        pos: 0x8650
        type: s4
        doc: Days counted in total.
      pocket_flags:
        pos: 0x865B
        size: 15
        doc: One per pocket (dPrivateData_c::mPocketFlags).
      flags0:
        pos: 0x866B
        size: 20
        doc: |
          160 player flags, bank 0. Flag n is byte n / 8, bit n % 8 from the low bit
          (dPrivateData_c::isFlag0); the named ones are in enum private_flag0 (41 is the reset flag).
      flags1:
        pos: 0x867F
        size: 16
        doc: 128 flags, bank 1 (what the player did today, such as talking to Pete or Gracie); see private_flag1.
      flags2:
        pos: 0x868F
        size: 16
        doc: 128 flags, bank 2; none of them are named in the decomp.
      flags3:
        pos: 0x869F
        size: 16
        doc: 128 flags, bank 3; none of them are named in the decomp.
      songs:
        pos: 0x861A
        size: 10
        doc: The K.K. songs the player has, 80 bits (dPrivateSongs_c), indexed like the catalog.
      gyroids:
        pos: 0x8624
        size: 16
        doc: The gyroids the player has collected, 128 bits (dPrivateGyroids_c).
      shop_vote:
        pos: 0x86AF
        type: u1
        doc: The Nookington's vote.
      shampoodle_visits:
        pos: 0x86B0
        type: u1
        doc: Hair stylings at Shampoodle, up to 15.
      cafe_visits:
        pos: 0x86B1
        type: u1
        doc: Days with a coffee at The Roost, up to 15.
      sable_talk_days:
        pos: 0x86B2
        type: u1
      nook_purchases:
        pos: 0x86B3
        type: u1
        doc: Up to 50.
      resetti_visits:
        pos: 0x86B4
        type: u1
      bridge_vote_x:
        pos: 0x86BA
        type: s1
        doc: The block voted for the new bridge, -1 = none.
      bridge_vote_y:
        pos: 0x86BB
        type: s1
      building_vote:
        pos: 0x86BC
        type: u1
        doc: 1 windmill, 2 lighthouse.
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
  mail:
    doc: |
      dMail_c (0x390 bytes) at its true start. Player letters begin at player + 0x56EA; the
      `letter` type below is anchored at 0x56E0, ten bytes early, which is why its text offsets
      are ten larger than these.
    seq:
      - id: to_address
        size: 0xC2
        doc: dMailAddress_c, the addressee (a player id, a villager id or none, by the type byte at +0xC0).
      - id: from_address
        size: 0xC2
        doc: dMailAddress_c, the sender.
      - id: header
        type: str
        size: 0x42
        doc: '"Dear <name>," with the name position in name_pos.'
      - id: body
        type: str
        size: 0x182
      - id: footer
        type: str
        size: 0x42
      - id: name_pos
        type: u1
        doc: Where the recipient's name goes in the header.
      - id: paper
        type: u1
        doc: Stationery index.
      - id: status
        type: u1
        doc: Bits 4-0 status, bit 5 invite flag, bits 7-6 a small value.
      - id: sender_kind
        type: u1
      - id: present
        type: u2
        doc: Attached item, 0xFFF1 = none.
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
      - id: species
        type: u1
        doc: dAnimalTemplate_c::mSpecies.
      - id: birthday_month
        type: u1
      - id: birthday_day
        type: u1
      - id: room_layout
        type: s1
      - id: liked_style
        type: s1
        doc: Clothing / design style the villager likes.
      - id: disliked_style
        type: s1
      - id: favourite_furniture_color
        type: u1
      - id: favourite_furniture_series
        type: s1
      - id: looks_and_tastes
        type: u1
        doc: Personality (high nibble) and the new/old/adult/kiddy furniture taste bits.
      - id: starter_flags
        type: u1
        doc: Bit 7 set = a starter villager (as pack.bin carries them).
      - id: unknown_19bc
        size: 4
      - id: worn_design
        type: pattern
        size: 0x880
        doc: The pattern on the villager's shirt (dAnimal_c::mClothDesign).
      - id: place_change_time
        size: 8
        doc: dTimeStamp_c, when the villager last changed place.
      - id: version
        type: s4
      - id: id_land
        type: land_id
      - id: id_land_2
        type: land_id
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
        size: 1
      - id: previous_land
        type: land_id
        doc: The town the villager lived in before (dLandID_c).
      - id: unknown_2322
        size: 2
      - id: memories
        type: animal_memory
        size: 0x8C
        repeat: expr
        repeat-expr: 16
        doc: What the villager remembers of each player (dAnimalMemory_c); friendship is signed.
      - id: quest
        size: 0x82
        doc: dQuestVillagerWish_c, the villager's request.
      - id: letter
        type: mail
        size: 0x390
        doc: The letter the villager has ready (a dMail_c).
      - id: event_state
        size: 4
        doc: dAnimalEventState_c.
      - id: current_shirt
        type: u2
        doc: What the villager is wearing (0x2FFA); default_shirt is only the pack default.
      - id: gifts
        type: u2
        repeat: expr
        repeat-expr: 4
        doc: Furniture gifted by players (dAnimal_c::mNewItems); 0xFFF1 = empty.
      - id: current_wallpaper
        type: u2
      - id: current_flooring
        type: u2
      - id: held_item
        type: u2
        doc: What the villager carries.
      - id: boxed_furniture_mask
        type: u2
      - id: town_tune
        size: 16
        doc: dSaveMelody_c, the tune the villager takes along when moving.
      - id: spot
        size: 0x14
        doc: dAnimalSpot_c, where the villager stands in town (time, x, z, type, group).
      - id: state
        type: u1
        enum: villager_state
        doc: |
          Top bits of a u16: 0x80 moving out, 0x40 moving in, 0x20 quest started. The enum names the
          two common combinations.
      - id: unknown_3031
        size: 1
      - id: join_type
        type: u1
        doc: 4 when cleared.
      - id: unused_marker_1
        type: u1
        doc: dAnimal_c::mDayPlace; 3 together with unused_marker_2 = 4 marks a never-used slot.
      - id: unused_marker_2
        type: u1
        doc: dAnimal_c::mPlace, 4 (asleep) when cleared.
      - id: unknown_3035
        size: 0xB
  animal_memory:
    doc: dAnimalMemory_c (0x8C bytes), one villager's memory of one player.
    seq:
      - id: flags
        size: 4
      - id: last_talk_time
        size: 8
        doc: dTimeStamp_c.
      - id: player
        type: personal_id
      - id: land
        type: land_id
      - id: talk_count
        type: u2
      - id: nickname
        type: str
        size: 18
        doc: What the villager calls the player.
      - id: greeting
        type: str
        size: 34
      - id: present
        type: u2
      - id: last_clothes
        type: u2
        doc: The shirt the villager last commented on.
      - id: friendship
        type: s1
        doc: -128 .. 127.
      - id: impression
        type: u1
      - id: event_flags
        type: u1
      - id: padding
        size: 1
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
  visitor:
    0: not_set
    1: town_event
    2: joan
    3: kk
    4: none
    5: wisp
    6: ufo
    7: wendell
    8: pascal
    9: saharah
  town_flag:
    0x0: rover_greeted
    0x1: turnips_spoiled
    0x4: gulliver_awake
    0x5: racco_appeared
    0x7: build_windmill
    0x8: build_lighthouse
    0x9: build_fountain
    0xa: public_works_funded
    0xb: public_works_vote
    0xc: lighthouse_built
    0xd: windmill_built
    0xe: reset_open
    0x11: wisp_weeding
    0x12: ufo_shot
    0x13: ufo_shot_before
    0x16: ufo_flown
    0x17: gracie_in_shop
    0x19: ufo_str_draw
    0x1a: flag6_backup
    0x1f: bus_net_event_done
  private_flag0:
    0x0: fund_explained
    0x1: rover_greeted
    0x2: bee_stung
    0x3: joan_met
    0x4: pete_met
    0x5: harriet_met
    0x6: harriet_makeover_told
    0x7: harriet_makeover_done
    0x8: nook_points_told
    0x9: shop_vote_decided
    0xa: shop_opened
    0xb: house_renovating
    0xc: house_tour
    0xd: part_time_job
    0xe: op_nook_greeted
    0xf: tortimer_met
    0x11: golden_can_received
    0x12: joined_as_visitor
    0x13: public_works_voted
    0x14: redd_member
    0x15: redd_referral_asked
    0x16: redd_referral_paid
    0x17: sable_talked
    0x19: house_complete
    0x1a: cafe_visit
    0x1b: gracie_met
    0x1c: hra_rated
    0x1d: hra_no_letter
    0x1e: hra_has_result
    0x1f: lyle_met
    0x20: katrina_met
    0x21: gatekeeper_met
    0x22: cafe_served
    0x23: gracie_checked
    0x24: gracie_perfect
    0x25: kappn_met
    0x26: bus_return_ridden
    0x27: hra_joined
    0x28: travelling
    0x29: playing_unsaved
    0x2a: hra_house_model
    0x2b: hra_wide_house_model
    0x2c: hra_two_story_model
    0x2d: fishing_entered
    0x2e: theater_seen
    0x30: newcomer_done
    0x31: job_changed
    0x32: job_scolded
    0x37: goddess_met
    0x38: bridge_survey_heard
    0x39: tower_survey_heard
    0x46: card_reissue
    0x47: lost_child_met
    0x48: lost_child_returned
    0x4a: lost_child_thanks
    0x4d: kk_met
    0x4e: auction_visited
    0x4f: mom_first_letter
    0x50: suntan
    0x51: dug_gold_scoop
    0x52: dug_gold_pachinko
    0x53: balloon_gold_pachinko
    0x54: blanca_met
    0x57: dist_mail_pending
    0x58: reset_count_dropped
    0x59: resetti_sorry_1
    0x5a: resetti_sorry_2
    0x5b: resetti_sorry_3
    0x5c: reset_center_shovel
    0x5d: reset_center_visit2
    0x5e: reset_center_visit3
    0x5f: reset_center_visit4
    0x60: reset_center_don_visit
    0x61: don_met
    0x62: wisp_met
    0x63: wisp_lamp_lost_told
    0x64: wisp_lamp_returned
    0x65: wisp_summoned
    0x66: fund_donated
    0x67: bridge_thanked
    0x68: fountain_thanked
    0x69: tower_thanked
    0x6a: lighthouse_rebuilt_thanked
    0x6b: windmill_rebuilt_thanked
    0x6d: shop_vote_result
    0x6e: bug_off_entered
    0x6f: kicks_swap_asked
    0x70: city_visited
    0x71: gyroid_asked
    0x72: event_letter_held
    0x73: able_bought
    0x74: grace_bought
    0x75: golden_net_given
    0x76: golden_rod_given
    0x77: redd_turned_away
    0x78: drama_nook_heard
    0x79: drama_mabel_heard
    0x7a: drama_sable_heard
    0x7b: drama_labelle_heard
    0x7c: drama_gracie_heard
    0x7d: drama_pelly_heard
    0x7f: public_works_built
    0x80: gracie_step_seen
    0x81: house_flag_told
    0x82: charm_told
    0x83: redd_visited
    0x85: kk_first_song
    0x86: job_hello
    0x87: job_hello_again
    0x88: job_pockets_full
  private_flag1:
    0x1: harriet_styled
    0x3: redd_visited
    0x4: cafe_talked
    0x8: mabel_talked
    0x9: pete_talked
    0xa: nook_visit_points
    0xd: gracie_talked
    0xe: gracie_checked
    0xf: gracie_discount
    0x10: saharah_asked
    0x11: fishing_joined
    0x12: fishing_talked_before_start
    0x13: fishing_result_heard
    0x1b: gracie_checked_here
    0x1c: cafe_pelly_talked
    0x1d: cafe_phyllis_talked
    0x1e: cafe_kappn_talked
    0x20: cafe_resetti_talked
    0x21: cafe_don_talked
    0x27: nook_point_present
    0x29: shoes_shined
    0x2a: fountain_axe
    0x30: kk_talked
    0x31: kk_requested
    0x32: lost_child_pending
    0x33: lost_mother_met
    0x34: kk_song_given
    0x35: bug_off_joined
    0x36: bug_off_talked_before_start
    0x37: bug_off_result_heard
    0x38: bug_off_judged
    0x39: wendell_fed
    0x3a: wendell_design
    0x3b: wendell_dist_design
    0x3c: wisp_found
    0x3d: gulliver_met
    0x40: phineas_prize
    0x44: wendell_dist_offered
    0x45: birthday_greeted
    0x48: redd_bought_1
    0x49: redd_bought_2
    0x4a: redd_bought_3
    0x4b: cafe_served
    0x4c: cafe_valentine
  villager_state:
    0x00: living
    0x80: frozen
    0xC0: just_moved_in
