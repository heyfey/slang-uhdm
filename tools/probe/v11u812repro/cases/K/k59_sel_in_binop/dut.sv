module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 2'b11 + 2'b01;
    assign o[i] = p[0] + 1;
  end
endmodule
