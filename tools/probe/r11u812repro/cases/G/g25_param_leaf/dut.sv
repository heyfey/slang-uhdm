module top(output int o [3]);
  localparam q = 1'b1;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = q + 1'b1;
    assign o[i] = p;
  end
endmodule
