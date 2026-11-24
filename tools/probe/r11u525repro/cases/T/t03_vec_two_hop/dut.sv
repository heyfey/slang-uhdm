// § tdChainBaseFirst525 (residue, tools/probe/r11u525repro/README.md)
module dut(input logic [31:0] a, output logic [31:0] o);
  typedef logic [7:0] word_t;
  typedef word_t [1:0] pair_t;
  typedef pair_t [1:0] entry_t;
  entry_t e;
  assign e = a;
  assign o = e;
endmodule
