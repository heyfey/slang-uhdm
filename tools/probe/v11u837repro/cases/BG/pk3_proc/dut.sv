typedef logic [7:0] t0;
typedef t0 [1:0] t1;
typedef t1 [2:0] t2;
module top(input logic x, output logic signed [31:0] n, output logic w);
  always_comb n = $bits(t2);
  assign w = x;
endmodule
