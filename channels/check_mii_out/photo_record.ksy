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

  The response, lookup and save routers (FUN_80076fd8, FUN_8007894c, FUN_80078d18) all
  send TH and TR to one store (+0xA11A0), and PH and the msgboard tag MO to another
  (+0x2547C0).

  TR is never requested in v512. No instruction loads 0x5452 except the URL switch and
  the three routers' comparisons, and no data table holds it. The thumbnail2 URL is
  therefore unreachable. TH is requested by FUN_80070830 (from FUN_800d438c), and PH by
  FUN_80070b20 (from FUN_8003e10c and FUN_8003e240).

  Image requirements (v512):

    TH  96 x 96 (0x60 x 0x60). FUN_800d438c checks the size and drops any other
        image, then decodes into a 0x4800-byte 16-bit buffer.
    PH  512 x 384 (0x200 x 0x180). FUN_8001abf0 checks the size, then decodes into
        0x60000 bytes.

  Both decode through FUN_802ce8d8 / FUN_802cea64 in main-image mode (last argument 0),
  so no Exif segment is needed. Mode 1, which these calls do not use, decodes the
  image embedded in an Exif APP1 segment instead (FUN_802d221c). The main-image path
  skips APP0-APP15 and COM, accepts DQT/DHT/DRI, and requires SOF0. Baseline JPEG
  works, and progressive JPEG is rejected (FUN_802d0d08 returns -0x10).
  WiiLink24 notes that the JPEG "must carry an Exif header"; that is not required by
  these decoders and may apply only to the Message Board attachments.

  WiiLink24 writes only thumbnail.ces (TH) and photo.ces (PH). Its WC24 con_task bundle
  also carries the contest thumbnail as thumbnail_<id>.tpl (RGB565) and as a
  contest<n>.jpg attachment on the Message Board letters.

  This describes the decrypted, decompressed payload. The outer "MC" container (HMAC-SHA1, AES-128-CBC, LZ10)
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
    doc: |
      WiiLink24's PhotoHeader writes 8 zero bytes and then 8 bytes of FF (0x18-0x1F).
      Other CMOC lists have only 4 bytes of FF at 0x1C.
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
    doc: |
      Raw baseline JPEG, starting at 0x40 (the channel takes the cached sub-record
      pointer + 0x20, FUN_800d4520). 96 x 96 for TH, 512 x 384 for PH.
