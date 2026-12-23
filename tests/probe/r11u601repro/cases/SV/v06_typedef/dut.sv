// pass 601 grid SV v06_typedef (§ structPosInitElemBits601); README: tools/probe/r11u601repro/README.md
module top (output logic [31:0] q);
  typedef struct { int a; int b; int c; } t;
  t s = '{1, 2, 3};
  assign q = 0;
endmodule
