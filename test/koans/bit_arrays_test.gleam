import koans/bit_arrays

pub fn first_byte_test() {
  assert bit_arrays.first_byte(<<0x45, 0x00, 0x00>>) == Ok(0x45)
  assert bit_arrays.first_byte(<<>>) == Error(Nil)
}

pub fn split_packet_test() {
  let packet = <<4:size(4), 10:size(12), 1, 2, 3>>

  assert bit_arrays.split_packet(packet) == Ok(#(4, 10, <<1, 2, 3>>))
  assert bit_arrays.split_packet(<<1:size(4)>>) == Error(Nil)
}

pub fn checksum_test() {
  assert bit_arrays.checksum(<<1, 2, 3, 255>>) == 261
  assert bit_arrays.checksum(<<>>) == 0
}
