module top(input logic [7:0] a, output int o);
  localparam int W = $bits(~a);
  assign o = W;
endmodule
