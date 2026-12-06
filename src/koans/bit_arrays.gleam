/// Read the first byte of a bit array.
pub fn first_byte(data: BitArray) -> Result(Int, Nil) {
  todo
}

/// Decode a packet with a 4-bit version, a 12-bit length, and a payload.
pub fn split_packet(packet: BitArray) -> Result(#(Int, Int, BitArray), Nil) {
  todo
}

/// Sum every byte in a bit array.
pub fn checksum(data: BitArray) -> Int {
  todo
}
