pub fn first_byte(data: BitArray) -> Result(Int, Nil) {
  case data {
    <<byte, _rest:bits>> -> Ok(byte)
    _ -> Error(Nil)
  }
}

pub fn split_packet(packet: BitArray) -> Result(#(Int, Int, BitArray), Nil) {
  case packet {
    <<version:size(4), length:size(12), payload:bits>> ->
      Ok(#(version, length, payload))
    _ -> Error(Nil)
  }
}

pub fn checksum(data: BitArray) -> Int {
  case data {
    <<>> -> 0
    <<byte, rest:bits>> -> byte + checksum(rest)
    _ -> 0
  }
}
