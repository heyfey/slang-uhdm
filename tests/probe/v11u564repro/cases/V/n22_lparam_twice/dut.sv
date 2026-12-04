// pass 564 verifier grid V n22_lparam_twice (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(input logic signed [3:0] a, output logic [7:0] z);
  localparam type T1 = type(a);
  localparam type T2 = type(a);
  T1 x;
  T2 y;
  assign x = a;
  assign y = a;
  assign z = 8'(x) + 8'(y);
endmodule
