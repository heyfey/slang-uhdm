typedef logic [7:0] t0;
module top(input logic x, output logic signed [31:0] n, output logic w);
  typedef t0 t1 [1:0];
  assign n = $bits(t1);
  assign w = x;
endmodule
