module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    time t;
    assign o[i] = $bits(t);
  end
endmodule
