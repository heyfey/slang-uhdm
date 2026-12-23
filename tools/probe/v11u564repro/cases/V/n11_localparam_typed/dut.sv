// pass 564 verifier grid V n11_localparam_typed (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(input logic [3:0] a, output logic [7:0] z);
  localparam type(a) L = 4'h5;
  assign z = 8'(L);
endmodule
