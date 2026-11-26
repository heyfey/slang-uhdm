// varPortUnpackedIsArrayVar547: v11u547 attack VP/c05_ansi_out_implicit
module dut(input logic a, output var o [2]);
  assign o[0] = a;
  assign o[1] = ~a;
endmodule
