module top(output int o);
  logic [7:0] t;
  assign o = $bits(t);
endmodule
