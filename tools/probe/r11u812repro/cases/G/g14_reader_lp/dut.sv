module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    localparam q = p + 1;
    assign o[i] = q;
  end
endmodule
