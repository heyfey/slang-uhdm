module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 2'b1_1 + 2'b0_1;
    assign o[i] = p;
  end
endmodule
