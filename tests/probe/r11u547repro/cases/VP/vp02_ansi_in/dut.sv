// § varPortUnpackedIsArrayVar547: `input var` with an unpacked dimension
module dut(input var logic [7:0] a [2], output logic [7:0] o);
  assign o = a[0] ^ a[1];
endmodule
