module top(output int o);
  logic [31:0] x;
  assign o = $bits(x[7:4]);
endmodule
