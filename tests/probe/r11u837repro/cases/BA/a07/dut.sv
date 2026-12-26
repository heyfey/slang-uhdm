package pk;
  typedef bit t0;
endpackage
module top(input logic x, output logic signed [31:0] n, output logic w);
  assign n = $bits(pk::t0);
  assign w = x;
endmodule
