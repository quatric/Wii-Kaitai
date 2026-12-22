meta:
  id: con_detail
  file-extension:
    - ces
  endian: be
seq:
  - id: type
    type: str
    size: 2
    encoding: ascii
  - id: padding1
    size: 2
  - id: id1
    type: u4
  - id: id2
    type: u4
  - id: padding2
    size: 8
  - id: start
    type: u4
    doc: Timestamp, seconds since 2000.
  - id: end
    type: u4
    doc: Timestamp, seconds since 2000.
  - id: padding3
    size: 4
  - id: tag
    type: str 
    size: 2
    encoding: ascii
  - id: tag_size
    type: u2
  - id: id3
    type: u4
  - id: contest_id
    type: u4
  - id: unused
    type: b1
  - id: cancelled
    type: b1
  - id: results
    type: b1
  - id: preparing_results
    type: b1
  - id: judging
    type: b1
  - id: preparing_for_judging
    type: b1
  - id: open
    type: b1
  - id: new
    type: b1
  - id: unused2
    type: b3
  - id: special_award
    type: b1
  - id: nickname_changing
    type: b1
  - id: souvenir_photo
    type: b1
  - id: thumbnail
    type: b1
  - id: worldwide
    type: b1
  - id: padding4
    type: u2
  - id: entry_count
    type: u4
    doc: |
      The number of Miis entered in this contest, as the server counts it (WiiLink24:
      SELECT COUNT(*) FROM contest_miis). This is the sub-record's +0x10.

      No client read of it has been found in v512. Every instruction that loads 0x4344
      was checked: they are the CD request builders (FUN_8006fa64, FUN_8007045c,
      FUN_800704ec, FUN_80070134), the record constructor, the URL switch, the routers,
      and the unrelated RFL "RNCD" magic. The channel copies the sub-record
      verbatim into a 0x348-byte buffer (FUN_80078518). Its CD accessors read only
      contest_id (+0x08, FUN_8007d810) and status (+0x0C, FUN_8007d168). The US message
      file has no entry-count caption either. The only Mii counter on the contest screens
      is the judging countdown, "N more Mii(s)" (miiContestTouhyouCount, message 0x1B8E,
      FUN_80046cc4). It counts the three picks per vote on the console and is not read
      from any file.
  - id: padding5
    type: u4
    repeat: expr
    repeat-expr: 5
  - id: topic
    type: str
    size: 32
    encoding: utf-16be
  - id: description
    type: str
    size: 64
    encoding: utf-16be