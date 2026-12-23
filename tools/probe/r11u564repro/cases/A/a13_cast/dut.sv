// pass 564 grid A a13_cast: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module dut(input logic [5:0] a, input logic [7:0] b, output logic [5:0] y);
  assign y = type(a)'(b);
endmodule
