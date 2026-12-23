// pass 601 grid SV v05_logic8_int (§ structPosInitElemBits601); README: tools/probe/r11u601repro/README.md
module top (output logic [31:0] q);
  struct { logic [7:0] a; int b; } s = '{1, 2};
  assign q = 0;
endmodule
