module top(output int o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = i + 2'b11;
  end
endmodule
