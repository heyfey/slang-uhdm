// pass 564 verifier grid V n08_wiretype (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(input logic [3:0] a, output logic [7:0] z);
  wire type(a) n;
  assign n = a;
  assign z = 8'(n);
endmodule
