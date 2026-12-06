// pass 601 grid SV v03_int3_repl (§ structPosInitElemBits601); README: tools/probe/r11u601repro/README.md
module top (output logic [31:0] q);
  struct { int a; int b; int c; } s = '{3{1}};
  assign q = 0;
endmodule
