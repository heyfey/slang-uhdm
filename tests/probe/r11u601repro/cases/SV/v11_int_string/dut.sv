// pass 601 grid SV v11_int_string (§ structPosInitElemBits601); README: tools/probe/r11u601repro/README.md
module top (output logic [31:0] q);
  struct { int a; string n; } s = '{1, "x"};
  assign q = 0;
endmodule
