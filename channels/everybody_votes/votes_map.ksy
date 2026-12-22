meta:
  id: votes_map
  file-extension: bin
  application: Everybody Votes Channel
  endian: be
doc: |
  CCC/image/mapN.bin - the "national results by region" map for country CCC.

  Not compressed, unlike the poll packs: 0x40 zero bytes, an RSA signature, then
  0xA000 bytes of image data. N is the map_version of a national result in
  votes.ksy, which is what makes the channel download the file.

  To draw the screen:
    1. For each region record of the result, flood fill region_mask from each of
       its seeds with the colour for its map_shade.
    2. Draw outline on top.
seq:
  - id: reserved
    size: 0x40
  - id: signature
    size: 0x100
  - id: region_mask
    size: 0x2000
    doc: |
      256x256, 1 bit per pixel, 32 bytes per row, most significant bit leftmost.
      A set bit can be filled; clear bits are borders and background.
  - id: outline
    size: 0x8000
    doc: |
      256x256, 4 bits per pixel, linear (not GX tiled), 128 bytes per row, left
      pixel in the high nibble. 0 is clear, 15 is solid black ink.
