//// Bit arrays: Gleam's syntax for binary data.

pub fn first_byte(data: BitArray) -> Result(Int, Nil) {
  case data {
    <<byte, _:bits>> -> Ok(byte)
    _ -> Error(Nil)
  }
}

pub type Packet {
  Packet(version: Int, length: Int, payload: BitArray)
}

pub fn decode_packet(packet: BitArray) -> Result(Packet, Nil) {
  case packet {
    <<version:size(4), length:size(12), payload:bits>> ->
      Ok(Packet(version:, length:, payload:))
    _ -> Error(Nil)
  }
}

pub fn checksum(data: BitArray) -> Int {
  checksum_loop(data, 0)
}

fn checksum_loop(data: BitArray, total: Int) -> Int {
  case data {
    <<byte, rest:bits>> -> checksum_loop(rest, total + byte)
    _ -> total
  }
}
