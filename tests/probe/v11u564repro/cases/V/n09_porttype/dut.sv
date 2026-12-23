// pass 564 verifier grid V n09_porttype (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(input logic [3:0] a, output type(a) b);
  assign b = a;
endmodule
