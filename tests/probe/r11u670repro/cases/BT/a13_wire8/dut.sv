module top(output int o);
  wire [7:0] t;
  assign o = $bits(t);
endmodule
