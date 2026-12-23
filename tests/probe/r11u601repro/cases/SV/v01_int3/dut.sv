// pass 601 grid SV v01_int3 (§ structPosInitElemBits601); README: tools/probe/r11u601repro/README.md
module top (output logic [31:0] q);
  struct { int a; int b; int c; } s = '{1, 2, 3};
  assign q = 0;
endmodule
