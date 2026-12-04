int gi = 3;
module top(output int o [2]);
  genvar gi;
  for (gi = 0; gi < 2; gi++) begin : g
    assign o[gi] = gi;
  end
endmodule
