// varPortUnpackedIsArrayVar547: v11u547 attack VP/c10_ansi_var_packed_ctl
module dut(input logic [3:0] a, output var logic [1:0][3:0] o);
  assign o[0] = a;
  assign o[1] = ~a;
endmodule
