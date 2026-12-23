module top(output int o);
  time t;
  localparam int W = $bits(t);
  assign o = W;
endmodule
