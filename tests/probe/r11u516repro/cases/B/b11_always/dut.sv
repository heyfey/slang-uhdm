module top(output int o);
  logic [31:0] v;
  always_comb o = $bits(v[3]);
endmodule
