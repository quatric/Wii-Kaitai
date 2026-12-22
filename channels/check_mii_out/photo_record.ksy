meta:
  id: photo_record
  title: Check Mii Out Channel - contest thumbnail and souvenir photo (TH, TR, PH)
  application: Check Mii Out Channel
  endian: be
doc: |
  One JPEG-carrying record from the photo family. The three list tags share one layout
  and differ only in where they are fetched from:

    TH (0x5448)  /contest/%u/thumbnail    small contest thumbnail
    TR (0x5452)  /contest/%u/thumbnail2   second contest thumbnail
    PH (0x5048)  /contest/%u/photo        souvenir photo

  Binary evidence (Check Mii Out Channel USA v512, WiiLink WAD, DOL at 0x80004000):
  the request dispatcher FUN_800742f8 maps 0x5448 to "/contest/%u/thumbnail" and 0x5452
  to "/contest/%u/thumbnail2". Both tags are received by the same response handler,
  FUN_80077e94, which differs from the other photo tag only in the cache it writes to.
  Nothing in the binary changes the decoding by tag, so the same parser is correct for
  all three.

  The JPEG must carry an Exif header or the Wii does not render it. This describes the
  decrypted, decompressed payload. The outer "MC" container (HMAC-SHA1, AES-128-CBC, LZ10)
  is described in cmoc_header.ksy.
seq:
  - id: tag
    type: str
    size: 2
    encoding: ASCII
    doc: TH, TR or PH. Repeated as the sub-tag at 0x20.
  - id: padding1
    size: 2
  - id: contest_number
    type: u4
    doc: Contest ID the photo belongs to.
  - id: padding2
    size: 4
  - id: error_code
    type: u4
    doc: Non-zero makes the channel raise an error dialog.
  - id: reserved
    size: 16
    doc: 12 zero bytes followed by FF FF FF FF at 0x1C.
  - id: sub_tag
    type: str
    size: 2
    encoding: ASCII
    doc: Same two characters as tag.
  - id: sub_record_size
    type: u2
    doc: Size of the sub-record, counted from 0x20. Equal to 32 plus the JPEG length.
  - id: unknown
    type: u4
    doc: Usually 1. No branch on it has been found in the binary.
  - id: padding3
    size: 24
  - id: jpeg
    size: sub_record_size - 32
    doc: Raw JPEG data, starting at 0x40. Must contain an Exif header.
