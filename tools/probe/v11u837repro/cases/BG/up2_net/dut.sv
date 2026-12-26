typedef logic [7:0] t0;
typedef t0 t1 [1:0];
module top(input logic x, output logic signed [31:0] n, output logic w);
  wire [31:0] nw = $bits(t1);
  assign n = nw;
  assign w = x;
endmodule
