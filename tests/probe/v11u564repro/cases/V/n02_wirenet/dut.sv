// pass 564 verifier grid V n02_wirenet (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(input logic [3:0] a, output logic [7:0] z);
  wire [3:0] n;
  assign n = a;
  var type(n) t;
  assign t = n;
  assign z = 8'(t);
endmodule
