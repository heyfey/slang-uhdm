typedef bit t0;
module top(input logic x, output logic signed [31:0] n, output logic w);
  typedef t0 t [3:0];
  always_comb n = $bits(t);
  assign w = x;
endmodule
