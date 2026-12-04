// pass 564 grid A a25_assigncmp: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module dut(input logic [5:0] a, output logic w);
  assign w = type(a) == type(logic [5:0]);
endmodule
