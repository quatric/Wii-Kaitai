meta:
  id: first
  file-extension:
    - dec
  endian: be
doc: |
  Check Mii Out Channel boot/config file, tag "FD".
  Bytes 0x00-0x1F are the common CMOC list header - see cmoc_header.ksy. Earlier
  revisions split 0x04-0x07 into id1/id2/country_code; those are the same bytes as the
  single big-endian u4 that con_info.ksy and mii_list.ksy declare. Because country codes
  fit in a byte, the low byte lands at 0x07, which is why the split happened to put
  country_code on the right byte while hiding the structure.

  The channel allocates the FD sub-record as 0x0C bytes (FUN_8005377c): the 8-byte
  sub-record header, then country_group, the flag byte, and a u2.
seq:
  - id: type
    type: str
    size: 2
    encoding: ascii
  - id: discontinued_flag
    type: u1
    doc: Non-zero shows the "service has been discontinued" notice.
  - id: padding0
    size: 1
  - id: country_code
    type: u4
    doc: Common-header country/region field; the low byte is the country code.
  - id: list_number
    type: u4
  - id: error_code
    type: u4
    doc: Non-zero makes the channel raise an error dialog.
  - id: padding2
    size: 12
  - id: padding3
    size: 4
    doc: Always FF FF FF FF.
  - id: tag
    type: str
    size: 2
    encoding: ascii
  - id: tag_size
    type: u2
  - id: unk8
    type: u4
  - id: country_group
    type: u1
    doc: Sub-record +0x08. Read by FUN_80053bbc, which clamps it to 1..255.
  - id: unk5
    type: b3
  - id: enable_scrolling_marquee
    type: b1
    doc: Bit 4 of the flag byte (sub-record +0x09). FUN_80052480 tests it. The marquee meaning is from earlier naming and has not been checked.
  - id: reenable_initials
    type: b1
    doc: Bit 3. Tested by FUN_8004eb04.
  - id: disable_initials
    type: b1
    doc: Bit 2. Tested by FUN_80035fcc.
  - id: show_mii_artisan_count
    type: b1
    doc: |
      Bit 1. Tested by FUN_800806a8. Shows "Mii Artisans Registered: N" on the Mii
      Artisan Rankings screen, with N taken from number_info +0x2C (FUN_8008b404).
      Earlier revisions called this show_mii_artisan_and_contest_mii_count. No contest
      counter depends on it.
  - id: show_posting_plaza_mii_count
    type: b1
    doc: |
      Bit 0. Tested by FUN_800806c0. Shows the Posting Plaza Mii counter, taken from
      number_info +0x28 (Regional) or +0x30 (Worldwide) (FUN_800975b0). The flag byte
      is copied into a global settings object at startup (FUN_80053a4c) and read back
      through FUN_80035fe4.
  - id: unk6
    type: u1
    doc: |
      The channel reads sub-record +0x0A..+0x0B (this byte and the language byte) as
      one big-endian u2 (FUN_80053b3c).
  - id: unk7
    type: b1
  - id: message_service_language_dutch
    type: b1
  - id: message_service_language_italian
    type: b1
  - id: message_service_language_spanish
    type: b1
  - id: message_service_language_french
    type: b1
  - id: message_service_language_german
    type: b1
  - id: message_service_language_english
    type: b1
  - id: message_service_language_japanese
    type: b1
