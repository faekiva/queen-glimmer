//// Bit arrays: Gleam's syntax for binary data.

/// Read the first byte of a bit array.
pub fn first_byte(data: BitArray) -> Result(Int, Nil) {
  todo
}

/// Once values need names, use a record rather than a tuple.
pub type Packet {
  Packet(version: Int, length: Int, payload: BitArray)
}

/// Decode a packet: a 4-bit version, a 12-bit length, and the rest as payload.
///
/// Bit array patterns bind segments of a given size:
/// `<<version:size(4), ...>>`. Build the record with label shorthand:
/// `Packet(version:, length:, payload:)`.
pub fn decode_packet(packet: BitArray) -> Result(Packet, Nil) {
  todo
}

/// Sum every byte in a bit array.
///
/// Write a private helper that carries the running total as an argument, so
/// the recursive call comes last. The stdlib names helpers like this with a
/// `_loop` suffix: `checksum_loop`.
pub fn checksum(data: BitArray) -> Int {
  todo
}
