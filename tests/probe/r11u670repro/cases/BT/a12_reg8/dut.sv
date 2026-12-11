module top(output int o);
  reg [7:0] t;
  assign o = $bits(t);
endmodule
