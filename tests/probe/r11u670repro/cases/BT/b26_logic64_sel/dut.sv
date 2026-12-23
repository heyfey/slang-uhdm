module top(output int o);
  logic [63:0] t;
  assign o = $bits(t[3]);
endmodule
