package pk;
  typedef logic [7:0] t0;
endpackage
typedef pk::t0 t1;
module top(input logic x, output logic signed [31:0] n, output logic w);
  always_comb n = $bits(t1);
  assign w = x;
endmodule
