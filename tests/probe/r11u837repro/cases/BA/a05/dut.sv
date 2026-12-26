typedef logic [7:0] t0;
typedef t0 t;
module top(input logic x, output logic signed [31:0] n, output logic w);
  assign n = $bits(t);
  assign w = x;
endmodule
