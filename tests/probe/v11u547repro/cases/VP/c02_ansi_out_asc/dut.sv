// varPortUnpackedIsArrayVar547: v11u547 attack VP/c02_ansi_out_asc
module dut(input logic [3:0] a, output var logic [3:0] o [0:1]);
  assign o[0] = a;
  assign o[1] = ~a;
endmodule
