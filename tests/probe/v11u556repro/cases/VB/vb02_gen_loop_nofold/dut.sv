int label;
module top(output int o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb o[i] = label + i;
  end
endmodule
