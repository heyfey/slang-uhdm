module top(output int o);
  always_comb for (int k = 0; k < 1; k++) o = $bits(o[k]);
endmodule
