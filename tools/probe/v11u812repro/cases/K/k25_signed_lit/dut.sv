module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 2'sb11 + 2'sb01;
    assign o[i] = p;
  end
endmodule
