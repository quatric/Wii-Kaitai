meta:
  id: votes
  file-extension: bin
  application: Everybody Votes Channel
  endian: be
doc: |
  voting.bin, CCC/YYYY/MMDD_q.bin and MMDD_r.bin - the poll pack, parsed by the
  channel's pack decoder. All three share this layout; unused tables have count 0.

  On the wire the pack is wrapped: 0x40 zero bytes, an RSA signature up to 0x140,
  then the compressed pack. Nintendo's files use LZ10 (first byte 0x10); WiiLink's
  server holds both LZ11 (0x11) and LZ10 files. This spec describes the
  decompressed data.

  Field names in capitals below (GENRE_CD0 and so on) are the originals, taken from
  the voting.bin decoder script in the channel's Wii Menu icon (arc/icon.cs).

  This header is PACKED, not naturally aligned. The u4 table offsets at 0x15, 0x1A,
  0x1F, 0x2A, 0x35, 0x3B and 0x41 all sit on odd addresses and the console reads them
  with unaligned 32-bit loads. Do not insert alignment padding when generating.

  Size bounds: 0x45 < filesize <= 0x10000. The header's last field starts at 0x41 and
  is four bytes wide, so the structure ends at 0x45 - which is exactly the constant
  the parser compares against.

  CRC32 covers [0x0C, filesize). All nine table offsets must be < filesize.
  Question timestamps must fall in [0x382F20, 0x120EB20] minutes since 2000-01-01,
  i.e. 2007-01-01 .. 2036-01-01; one out-of-range poll rejects the entire pack.
seq:
  - id: version
    type: u4
  - id: filesize
    type: u4
  - id: crc32
    type: u4
  - id: timestamp
    type: u4
  - id: country_code
    type: u1
  - id: publicity_flag
    type: u1
    doc: |
      Only affects worldwide results (not national). Booleanised to 0/1.
      Written to +0x22 of the worldwide UI result object.
  - id: question_version
    type: u1
  - id: result_version
    type: u1
  - id: national_question_entry_number
    type: u1
    doc: Client caps at 6 entries.
  - id: national_question_table_offset
    type: u4
  - id: worldwide_question_num
    type: u1
    doc: Client caps at 2 entries.
  - id: worldwide_question_offset
    type: u4
  - id: question_entry_number
    type: u1
  - id: question_table_offset
    type: u4
  - id: national_result_entry
    type: u1
    doc: Client caps at 13 entries.
  - id: national_result_offset
    type: u4
  - id: national_result_detailed
    type: u2
  - id: national_result_detailed_offset
    type: u4
  - id: position_entry_number
    type: u2
  - id: position_entry_offset
    type: u4
  - id: worldwide_result_entry_num
    type: u1
    doc: Client caps at 1 entry.
  - id: worldwide_result_table_offset
    type: u4
  - id: worldwide_result_detailed_num
    type: u2
    doc: Must be <= 0x80 (128) or the channel rejects the entire file.
  - id: worldwide_result_detailed_offset
    type: u4
  - id: country_name_entry_num
    type: u2
  - id: country_name_header_offset
    type: u4
instances:
    national_question_table:
      pos: national_question_table_offset
      type: national_question_table
      repeat: expr
      repeat-expr: national_question_entry_number
    worldwide_question_table:
      pos: worldwide_question_offset
      type: worldwide_question_table
      repeat: expr
      repeat-expr: worldwide_question_num
    question_entry_table:
      pos: question_table_offset
      type: question_entry_table
      repeat: expr
      repeat-expr: question_entry_number
    national_result_table:
      pos: national_result_offset
      type: national_result_table
      repeat: expr
      repeat-expr: national_result_entry
    national_result_detailed_table:
      pos: national_result_detailed_offset
      type: national_result_detailed_table
      repeat: expr
      repeat-expr: national_result_detailed
    position_entry_table:
      pos: position_entry_offset
      type: position_entry_table
      repeat: expr
      repeat-expr: >-
        position_entry_offset + position_entry_number * 2 <= _io.size ?
        position_entry_number : (_io.size - position_entry_offset) / 2
      doc: |
        Some WiiLink packs declare more entries than the file holds; the console
        never uses this count, so it is clamped here.
    worldwide_result_table:
      pos: worldwide_result_table_offset
      type: worldwide_result_table
      repeat: expr
      repeat-expr: worldwide_result_entry_num
    worldwide_result_detailed_table:
      pos: worldwide_result_detailed_offset
      type: worldwide_result_detailed_table
      repeat: expr
      repeat-expr: worldwide_result_detailed_num
    country_name_table:
      pos: country_name_header_offset
      type: country_name_table
      repeat: expr
      repeat-expr: country_name_entry_num
types:
  national_question_table:
    seq:
      - id: poll_id
        type: u4
      - id: poll_category_1
        type: u1
        enum: poll_category
        doc: GENRE_CD0, the genre.
      - id: poll_subcategory
        type: u1
        doc: |
          GENRE_CD1, the sub-genre. One numbering across all genres, so each value
          belongs to exactly one genre: 0-3 thoughts, 4-5 personality,
          6-7 surroundings, 8-9 experience, 10 knowledge. This holds in Nintendo's
          national polls. No sub-genre names were found in the channel, and no
          code that reads the value after storing it. WiiLink only ever sends
          3, 5, 7, 9 and 10.
      - id: opening_timestamp
        type: u4
        doc: OPEN_DATE, minutes since 2000-01-01.
      - id: closing_timestamp
        type: u4
        doc: CLOSE_DATE, minutes since 2000-01-01.
      - id: question_entry_count
        type: u1
        doc: LANGUAGE_NUM, one text entry per language. Must be <= 4.
      - id: question_entry_starting_point
        type: u4
        doc: CONTENT_INDEX, first entry in question_entry_table.
  worldwide_question_table:
    seq:
      - id: poll_id
        type: u4
      - id: poll_category_1
        type: u1
        enum: poll_category
        doc: GENRE_CD0, the genre.
      - id: poll_subcategory
        type: u1
        doc: |
          GENRE_CD1, the sub-genre. One numbering across all genres, so each value
          belongs to exactly one genre: 0-3 thoughts, 4-5 personality,
          6-7 surroundings, 8-9 experience, 10 knowledge. This holds in Nintendo's
          national polls. No sub-genre names were found in the channel, and no
          code that reads the value after storing it. WiiLink only ever sends
          3, 5, 7, 9 and 10.
      - id: opening_timestamp
        type: u4
        doc: OPEN_DATE, minutes since 2000-01-01.
      - id: closing_timestamp
        type: u4
        doc: CLOSE_DATE, minutes since 2000-01-01.
      - id: question_entry_count
        type: u1
        doc: LANGUAGE_NUM, one text entry per language. Must be <= 4.
      - id: question_entry_starting_point
        type: u4
        doc: CONTENT_INDEX, first entry in question_entry_table.
  question_entry_table:
    seq:
      - id: language_code
        type: u1
      - id: question_offset
        type: u4
      - id: response_1_offset
        type: u4
      - id: response_2_offset
        type: u4
    instances:
      question:
        io: _root._io
        pos: question_offset
        type: utf16_string
      response_1:
        io: _root._io
        pos: response_1_offset
        type: utf16_string
      response_2:
        io: _root._io
        pos: response_2_offset
        type: utf16_string
  national_result_table:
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
        doc: Booleanised. 0 in Nintendo's files, 1 in WiiLink's.
      - id: map_version
        type: u1
        doc: |
          Selects and triggers the map download. When the highest value among the
          saved national results is greater than the version stored in the save
          (starting from none), the channel fetches CCC/image/map<version>.bin and
          stores the new version. So a result carrying 2 makes it download
          map2.bin. The map is only drawn for a result whose value equals the
          stored version and is not 0. See votes_map.ksy.
      - id: national_result_detailed_table_count
        type: u1
      - id: starting_national_result_detailed_table_number
        type: u4
  national_result_detailed_table:
    doc: |
      One region of one result. It holds no region ID: the region is identified
      only by where its seeds land on the map. Nintendo lists regions in a
      different order in every result (shading appears in that order); WiiLink
      lists them by region ID. At most 70 are read per result.
    seq:
      - id: voters_response_1_num
        type: u4
      - id: voters_response_2_num
        type: u4
      - id: position_entry_table_count
        type: u1
      - id: starting_position_entry_table
        type: u4
    instances:
      seeds:
        io: _root._io
        pos: _root.position_entry_offset + starting_position_entry_table * 2
        type: position_entry_table
        repeat: expr
        repeat-expr: position_entry_table_count
        doc: |
          Read straight from the table offset. The console does not check these
          against position_entry_number (WiiLink writes the region count there,
          which can be smaller than the number of seeds actually used).
      response_1_permille:
        value: >-
          voters_response_1_num + voters_response_2_num == 0 ? 0 :
          voters_response_1_num * 1000 / (voters_response_1_num + voters_response_2_num)
      map_shade:
        value: >-
          response_1_permille >= 800 ? 10 :
          response_1_permille >= 700 ? 11 :
          response_1_permille >= 600 ? 12 :
          response_1_permille >= 510 ? 13 :
          response_1_permille >= 501 ? 14 :
          response_1_permille >= 500 ? 15 :
          response_1_permille >= 491 ? 16 :
          response_1_permille >= 401 ? 17 :
          response_1_permille >= 301 ? 18 :
          response_1_permille >= 201 ? 19 : 20
        doc: |
          Index into the channel's RGB5A3 shade table:
          10 #CD31CD, 11 #D56AD5, 12 #EE83EE, 13 #FFB4FF, 14 #FFCDFF (response 1 ahead),
          15 #E6E6E6 (even), 16 #CDFFCD, 17 #9CFF9C, 18 #6AE66A, 19 #31C531,
          20 #31B431 (response 2 ahead).
  position_entry_table:
    doc: |
      A flood-fill seed: one pixel inside one piece of a region on the 256x256 map.
      The fill spreads up, down, left and right over set bits of the map's region
      mask. A region with islands has one seed per piece.
    seq:
      - id: x
        type: u1
      - id: y
        type: u1
  worldwide_result_table:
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
      - id: total_worldwide_detailed_tables
        type: u1
        doc: One per country.
      - id: starting_worldwide_detailed_table_number
        type: u4
  worldwide_result_detailed_table:
    doc: |
      One country of the worldwide result. In Nintendo's files the four counts are
      votes for each response, then predictions for each response: across the
      countries they sum to the worldwide result's male + female votes and to its
      predictions. WiiLink's server writes male votes, then female votes, into
      the same slots and no predictions, so a Wii reads WiiLink's men as the
      country's votes and its women as the country's predictions.
    seq:
      - id: unused
        type: u4
        doc: |
          Unused. The channel copies it into its worldwide result object (and the
          save, see evc_save.ksy) but has no code that reads it back; only the four
          vote counts after it are read. 0 in every Nintendo and WiiLink file
          examined.
      - id: voters_response_1_num
        type: u4
      - id: voters_response_2_num
        type: u4
      - id: predictors_response_1_num
        type: u4
      - id: predictors_response_2_num
        type: u4
      - id: flag
        type: u1
        doc: Booleanised. 0 in every file examined.
      - id: country_table_count
        type: u1
        doc: Number of names for this country, one per language.
      - id: starting_country_table_number
        type: u4
        doc: First entry in country_name_table.
  country_name_table:
    seq:
      - id: language_code
        type: u1
      - id: text_offset
        type: u4
    instances:
      name:
        io: _root._io
        pos: text_offset
        type: utf16_string
  utf16_string:
    doc: UTF-16BE, ended by a 16-bit zero.
    seq:
      - id: code_units
        type: u2
        repeat: until
        repeat-until: _ == 0
enums:
    language_code:
      0: japanese
      1: english
      2: german
      3: french
      4: spanish
      5: italian
      6: dutch
      7: portuguese
      8: french_canada
    poll_category:
      0: thoughts
      1: personality
      2: surroundings
      3: experience
      4: knowledge
