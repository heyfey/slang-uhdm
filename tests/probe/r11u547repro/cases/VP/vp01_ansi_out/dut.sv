// § varPortUnpackedIsArrayVar547: `output var` with an unpacked dimension
module dut(input logic [7:0] a, output var logic [7:0] o [2]);
  assign o[0] = a;
  assign o[1] = ~a;
endmodule
