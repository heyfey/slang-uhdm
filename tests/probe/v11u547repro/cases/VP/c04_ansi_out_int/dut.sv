// varPortUnpackedIsArrayVar547: v11u547 attack VP/c04_ansi_out_int
module dut(input int a, output var int o [2]);
  assign o[0] = a;
  assign o[1] = a + 1;
endmodule
