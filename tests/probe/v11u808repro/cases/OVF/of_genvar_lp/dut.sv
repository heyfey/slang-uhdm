module top(output int o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam p = i + 2'b11;
    assign o[i] = p;
  end
endmodule
