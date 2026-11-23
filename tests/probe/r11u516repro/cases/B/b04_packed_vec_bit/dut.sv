module top(output int o);
  logic [31:0] v;
  assign o = $bits(v[3]);
endmodule
