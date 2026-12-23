module top(output int o [2][2]);
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 2; j++) begin : h
      localparam p = 1'b1 + 1'b1;
      assign o[i][j] = p;
    end
  end
endmodule
