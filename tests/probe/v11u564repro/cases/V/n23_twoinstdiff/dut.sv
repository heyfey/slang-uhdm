// pass 564 verifier grid V n23_twoinstdiff (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module child #(parameter int K = 1) (input logic [3:0] a, output logic [7:0] z);
  var type(a) t;
  assign t = a + K;
  assign z = 8'(t);
endmodule
module dut(input logic [3:0] a, output logic [7:0] z1, z2);
  child #(.K(2)) u1(.a(a), .z(z1));
  child #(.K(3)) u2(.a(a), .z(z2));
endmodule
