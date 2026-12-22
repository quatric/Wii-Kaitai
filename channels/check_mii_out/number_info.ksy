meta:
  id: number_info
  title: Check Mii Out Channel - number_info (NI)
  application: Check Mii Out Channel
  file-extension: ces
  endian: be
doc: |
  The counters file, fetched from /<country>/number_info with list tag "NI" (0x4E49).
  It holds the numbers behind the Posting Plaza Mii counter and the "Mii Artisans
  Registered" line. None of them are per contest.

  The v512 binary reads three u4 counters from the NI sub-record, not two (offsets
  are from the sub-record start at 0x20):

    +0x08 (file 0x28)  FUN_80097698  Plaza Mii counter, Search Area "Regional"
    +0x0C (file 0x2C)  FUN_8008b4d4  "Mii Artisans Registered: N" on the Mii Artisan
                                     Rankings screen (message 0x11A4)
    +0x10 (file 0x30)  FUN_80097690  Plaza Mii counter, Search Area "Worldwide"

  The Plaza counter (FUN_800975b0) chooses +0x08 or +0x10 from the Search Area mode,
  which FUN_8008d330 sets: mode 1 is labelled with message 0xFD4 "Regional" and mode 2
  with 0xFD5 "Worldwide". The counter widget is the miiCounter layout (one icon and
  one number pane, T_miiCounter_00).

  Two FD (first) flag bits gate the displays. Bit 0 of FD+0x29 shows the Plaza Mii
  counter, and bit 1 shows the artisan count (see first.ksy). FUN_800805b4 only fetches
  this file when one of the two bits is set.

  The channel accepts an NI sub-record of any declared size below 0x61
  (FUN_80062e4c). WiiLink24 writes sub_tag_size 16, which stops after the artisan
  count. With that file the Worldwide counter reads past the record.

  Layout is the standard CMOC list header (see cmoc_header.ksy) followed by one
  sub-record. Wrapped in the usual "MC" container: HMAC-SHA1, AES-128-CBC, LZ10.
seq:
  - id: tag
    contents: 'NI'
  - id: flags
    type: u2
    doc: Zero in this file.
  - id: country_region
    type: u4
  - id: list_number
    type: u4
  - id: error_code
    type: u4
    doc: Non-zero makes the channel raise an error dialog.
  - id: reserved
    size: 12
  - id: sentinel
    size: 4
    doc: Always FF FF FF FF.
  - id: sub_tag
    contents: 'NI'
  - id: sub_tag_size
    type: u2
    doc: Size of the sub-record including this 8-byte header. 16 from WiiLink, 20 to carry the Worldwide counter.
  - id: unknown
    type: u4
    doc: |
      The u4 present at +0x04 of every CMOC sub-record header. WiiLink writes
      0 or 1 and nothing breaks; no branch on it has been found.
  - id: number_of_miis
    type: u4
    doc: |
      Plaza Mii count shown when the Search Area is "Regional" (sub-record +0x08,
      read by FUN_80097698).
  - id: number_of_mii_artisans
    type: u4
    doc: |
      Shown as "Mii Artisans Registered: N" on the Mii Artisan Rankings screen
      (sub-record +0x0C, read by FUN_8008b4d4).
  - id: number_of_miis_worldwide
    type: u4
    if: sub_tag_size >= 20
    doc: |
      Plaza Mii count shown when the Search Area is "Worldwide" (sub-record +0x10,
      read by FUN_80097690). Absent from WiiLink's 16-byte sub-record.
