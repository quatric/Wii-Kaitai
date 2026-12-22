meta:
  id: votesch
  file-extension: dat
  application: Everybody Votes Channel
  endian: be
doc: |
  VoteCh.dat, the channel's save. 0x20000 bytes.

  Offsets come from the channel's load routine, which copies each block out of a
  single buffer, and from the decoder script in its Wii Menu icon.
instances:
  settings:
    pos: 0
    type: settings
  miis:
    pos: 0x1020
    type: mii
    size: 0xa0
    repeat: expr
    repeat-expr: 6
  national_questions:
    pos: 0x13e0
    type: question
    size: 0x5e0
    repeat: expr
    repeat-expr: 6
  worldwide_questions:
    pos: 0x3720
    type: question
    size: 0x5e0
    repeat: expr
    repeat-expr: 2
  unknown_42e0:
    pos: 0x42e0
    type: u1
  results:
    pos: 0x4300
    type: result
    size: 0x100
    repeat: expr
    repeat-expr: 13
    doc: National results. The last one is the most recently received.
  worldwide_result:
    pos: 0x5000
    type: worldwide_result
    size: 0xa120
  result_questions:
    pos: 0xf120
    type: question
    size: 0x5e0
    repeat: expr
    repeat-expr: 13
    doc: The question belonging to each entry of results, by index.
  worldwide_result_question:
    pos: 0x13d80
    type: question
    size: 0x5e0
  unknown_14360:
    pos: 0x14360
    type: u1
  map:
    pos: 0x14380
    type: map
    doc: The downloaded CCC/image/mapN.bin without its header and signature.
  map_version:
    pos: 0x1e380
    type: u1
    doc: N of the stored map, 0 if none. A result naming a higher N triggers a download.
  countries:
    pos: 0x1e3a0
    type: countries
    size: 0x540
  unknown_1e8e0:
    pos: 0x1e8e0
    size: 4
    doc: A u2 followed by two u1, each read separately.
  unknown_1e900:
    pos: 0x1e900
    size: 0x20
  crc32:
    pos: 0x1e920
    type: u4
    doc: |
      CRC32 of everything before it. Only checked once the country block has been
      filled in.
types:
  settings:
    seq:
      - id: unknown
        type: u1
      - id: country_code
        type: u1
      - id: language_index
        type: u1
        doc: The index of the language selected in the menu.
      - id: unknown2
        size: 5
      - id: time_offset
        type: s8
      - id: unknown3
        size: 16
      - id: country_names
        type: region_name
        repeat: expr
        repeat-expr: 16
      - id: province_names
        type: region_name
        repeat: expr
        repeat-expr: 16
  region_name:
    seq:
      - id: name
        type: str
        size: 128
        encoding: UTF-16BE
  mii:
    seq:
      - id: mii_id
        type: mii_id
      - id: mac_address
        type: mac_address
      - id: name
        type: str
        size: 20
        encoding: UTF-16BE
      - id: unknown
        size: 4
      - id: predictions_right
        type: u2
      - id: predictions_wrong
        type: u2
      - id: opinion_score
        type: u1
        repeat: expr
        repeat-expr: 5
        doc: |
          0-100 per genre (poll_category order in votes.ksy). Drops by 15 when the
          Mii's vote matches the majority of their gender and rises when it does not.
      - id: prediction_score
        type: u1
        repeat: expr
        repeat-expr: 5
        doc: 0-100 per genre. Rises for a right prediction, falls for a wrong one.
      - id: unknown2
        size: 2
      - id: gender
        type: u1
        enum: gender
      - id: rest
        size-eos: true
  mii_id:
    seq:
      - id: mii_info
        type: u1
        doc: According to HEYimHeroic, information about the Mii.
      - id: timestamp
        type: u1
        repeat: expr
        repeat-expr: 3
        doc: According to HEYimHeroic, part of a creation timestamp.
  mac_address:
    seq:
      - id: checksum
        type: u1
        doc: Sum of the first 3 bytes of the MAC address, modulo 256.
      - id: remaining_bytes
        type: u1
        repeat: expr
        repeat-expr: 3
  question:
    seq:
      - id: question_id
        type: u4
      - id: start_timestamp
        type: u4
        doc: Minutes since 2000-01-01.
      - id: end_timestamp
        type: u4
      - id: unknown
        type: u1
      - id: poll_category_1
        type: u1
        doc: Genre. Selects which Mii score the poll changes.
      - id: poll_subcategory
        type: u1
      - id: unknown2
        size: 5
      - id: question
        type: str
        size: 200
        encoding: UTF-16BE
        repeat: expr
        repeat-expr: 4
      - id: response_1
        type: str
        size: 80
        encoding: UTF-16BE
        repeat: expr
        repeat-expr: 4
      - id: response_2
        type: str
        size: 80
        encoding: UTF-16BE
        repeat: expr
        repeat-expr: 4
      - id: unknown3
        size: 24
      - id: mii_votes
        type: u1
        repeat: expr
        repeat-expr: 6
        doc: Response chosen by each registered Mii, 0 if none.
      - id: mii_predictions
        type: u1
        repeat: expr
        repeat-expr: 6
  result:
    seq:
      - id: poll_id
        type: u4
      - id: male_voters_response_1_num
        type: u4
      - id: male_voters_response_2_num
        type: u4
      - id: female_voters_response_1_num
        type: u4
      - id: female_voters_response_2_num
        type: u4
      - id: predictors_response_1_num
        type: u4
      - id: predictors_response_2_num
        type: u4
      - id: show_voter_number_flag
        type: u1
      - id: map_version
        type: u1
      - id: num_seeds
        type: u1
      - id: animation_shown
        type: u1
      - id: seed_x
        type: u1
        repeat: expr
        repeat-expr: 72
      - id: seed_y
        type: u1
        repeat: expr
        repeat-expr: 72
      - id: seed_shade
        type: u1
        repeat: expr
        repeat-expr: 72
        doc: 10-20, see map_shade in votes.ksy.
  worldwide_result:
    seq:
      - id: poll_id
        type: u4
      - id: male_voters_response_1_num
        type: u4
      - id: male_voters_response_2_num
        type: u4
      - id: female_voters_response_1_num
        type: u4
      - id: female_voters_response_2_num
        type: u4
      - id: predictors_response_1_num
        type: u4
      - id: predictors_response_2_num
        type: u4
      - id: num_countries
        type: u1
        doc: |
          The four per-country arrays below are votes and predictions from
          Nintendo, but male and female votes from WiiLink. See votes.ksy.
      - id: animation_shown
        type: u1
      - id: publicity_flag
        type: u1
      - id: padding
        type: u1
      - id: unused
        type: u4
        repeat: expr
        repeat-expr: 128
        doc: Never read back by the channel.
      - id: voters_response_1
        type: u4
        repeat: expr
        repeat-expr: 128
      - id: voters_response_2
        type: u4
        repeat: expr
        repeat-expr: 128
      - id: predictors_response_1
        type: u4
        repeat: expr
        repeat-expr: 128
      - id: predictors_response_2
        type: u4
        repeat: expr
        repeat-expr: 128
      - id: flag
        type: u1
        repeat: expr
        repeat-expr: 128
      - id: name_language
        size: 7
        repeat: expr
        repeat-expr: 128
      - id: names
        type: country_names
        size: 294
        repeat: expr
        repeat-expr: 128
  country_names:
    seq:
      - id: name
        type: str
        size: 42
        encoding: UTF-16BE
        repeat: expr
        repeat-expr: 7
  map:
    seq:
      - id: region_mask
        size: 0x2000
      - id: outline
        size: 0x8000
  countries:
    seq:
      - id: header
        size: 0x20
      - id: country_codes
        type: u1
        repeat: expr
        repeat-expr: 128
      - id: unknown
        size: 128
      - id: language_codes
        size: 4
        repeat: expr
        repeat-expr: 128
      - id: rest
        size-eos: true
enums:
  gender:
    0: male
    1: female
