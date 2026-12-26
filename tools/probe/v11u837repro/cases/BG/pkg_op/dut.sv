package pk;
  typedef logic [7:0] t0;
  typedef t0 t1;
endpackage
module top(input logic x, output logic signed [31:0] n, output logic w);
  assign n = $bits(pk::t1) + 1;
  assign w = x;
endmodule
