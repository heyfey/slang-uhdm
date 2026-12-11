module top(output int o [3]);
  time t;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = $bits(t);
  end
endmodule
