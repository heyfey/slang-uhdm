module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    for (genvar j = 0; j < p + 1; j++) begin : h
      assign o[i] = j;
    end
  end
endmodule
