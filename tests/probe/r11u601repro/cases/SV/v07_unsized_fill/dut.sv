// pass 601 grid SV v07_unsized_fill (§ structPosInitElemBits601); README: tools/probe/r11u601repro/README.md
module top (output logic [31:0] q);
  struct { int a; int b; int c; } s = '{1, '1, 3};
  assign q = 0;
endmodule
