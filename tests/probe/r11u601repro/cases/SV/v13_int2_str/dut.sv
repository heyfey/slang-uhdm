// pass 601 grid SV v13_int2_str (§ structPosInitElemBits601); README: tools/probe/r11u601repro/README.md
module top (output logic [31:0] q);
  struct { int a; int b; } s = '{1, "ab"};
  assign q = 0;
endmodule
