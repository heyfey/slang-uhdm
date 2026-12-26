typedef bit t0;
module top(input logic x, output logic signed [31:0] n, output logic w);
  always_comb n = $bits(t0);
  assign w = x;
endmodule
