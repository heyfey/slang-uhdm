module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 3'o3 + 3'o1;
    assign o[i] = p;
  end
endmodule
