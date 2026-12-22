meta:
  id: con_task
  file-extension:
    - ces
  endian: be
doc: |
  The channel does not fetch con_task<lang>.bin with its own HTTP code. FUN_80066a20
  formats http://<static host>/%d/con_task%d.bin into a WiiConnect24 download-task
  descriptor (0x168 = 360 and 0x5A0 = 1440 at +0x80/+0x84, read as a 6-hour interval
  and a 24-hour margin). WC24 then fetches and decrypts it.

  WiiLink24 serves an encrypted WC24 mail bundle at that URL (contest/contest_mail.go):
  AES with the key the channel ships as Basic/Nwc24/enckey.key (BE 37 15 C3 ...),
  RSA-signed and checked against Basic/Nwc24/signkey_wii.pub. Inside are:

    * a data message (X-Wii-Cmd 00080001, X-Wii-Tag 00000001) carrying
      con_detail<lang>.bin (a CD record, see con_detail.ksy) and, when the contest has a
      thumbnail, thumbnail_<id>.tpl (RGB565 TPL data without its 0x40-byte header);
    * one Wii Message Board letter per contest (X-Wii-MB-OptOut, X-Wii-MB-NoReply,
      X-Wii-AltName "Check Mii Out Channel"): UTF-16BE text, cmoc_letterform.arc
      attached as application/x-wii-msgboard, and an optional contest<n>.jpg.

  The fields below come from the RiiConnect24 description and have not been matched to
  that bundle. They may describe the data a WC24 task leaves behind, not the bytes at
  the URL.
seq:
  - id: version
    type: u4
  - id: cd_size_offset
    type: u4
  - id: crc32
    type: u4
    doc: This crc32 is for the data starting at cd_offset, and the size for the data is the number in cd_size_offset.
  - id: image_size_offset
    type: u4
  - id: image_crc32
    type: u4
    doc: CRC32 for the contest image.
  - id: unknown1
    type: u4
  - id: date_offset
    type: u4
  - id: unknown2
    type: u4
  - id: cd_tag
    type: str
    size: 2
    encoding: ascii
  - id: cd_size
    type: u2
  - id: contest_no_offset
    type: u4
  - id: contest_status_offset
    type: u4
  - id: unknown4
    type: u4
  - id: unknown5
    type: u4
