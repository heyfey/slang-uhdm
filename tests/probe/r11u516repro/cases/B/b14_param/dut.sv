module top(output int o);
  logic [3:0][7:0] pk;
  localparam int W = $bits(pk[1]);
  assign o = W;
endmodule
