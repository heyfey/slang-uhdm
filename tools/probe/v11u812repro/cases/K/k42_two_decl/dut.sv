module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1, r = 1'b1 + 1'b0;
    assign o[i] = p + r;
  end
endmodule
