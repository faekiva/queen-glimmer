import gleam/string
import koans/bit_arrays.{Packet}
import koans/style

pub fn first_byte_test() {
  assert bit_arrays.first_byte(<<0x45, 0x00, 0x00>>) == Ok(0x45)
  assert bit_arrays.first_byte(<<>>) == Error(Nil)
}

pub fn decode_packet_test() {
  let packet = <<4:size(4), 10:size(12), 1, 2, 3>>

  assert bit_arrays.decode_packet(packet)
    == Ok(Packet(version: 4, length: 10, payload: <<1, 2, 3>>))
  assert bit_arrays.decode_packet(<<1:size(4)>>) == Error(Nil)
}

pub fn decode_packet_style_test() {
  let code = style.function_source(in: "bit_arrays", named: "decode_packet")

  assert string.contains(code, "version:,")
    as "Build the record with label shorthand: Packet(version:, length:, payload:)."
}

pub fn checksum_test() {
  assert bit_arrays.checksum(<<1, 2, 3, 255>>) == 261
  assert bit_arrays.checksum(<<>>) == 0
}

pub fn checksum_style_test() {
  let code = style.module_source(in: "bit_arrays")

  assert string.contains(code, "fn checksum_loop(")
    as "Write a private helper, fn checksum_loop(data: BitArray, total: Int) -> Int, that carries the running total."
}

pub fn conventions_test() {
  style.check_conventions(in: "bit_arrays")
}
