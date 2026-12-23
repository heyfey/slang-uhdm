// pass 601 grid SV v04_int3_named (§ structPosInitElemBits601); README: tools/probe/r11u601repro/README.md
module top (output logic [31:0] q);
  struct { int a; int b; int c; } s = '{a:1, b:2, c:3};
  assign q = 0;
endmodule
