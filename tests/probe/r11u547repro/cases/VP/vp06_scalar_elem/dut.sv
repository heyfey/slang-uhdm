// § varPortUnpackedIsArrayVar547: one-bit elements
module dut(input logic a, output var logic o [4]);
  assign o[0] = a;
  assign o[1] = ~a;
  assign o[2] = a;
  assign o[3] = 1'b0;
endmodule
