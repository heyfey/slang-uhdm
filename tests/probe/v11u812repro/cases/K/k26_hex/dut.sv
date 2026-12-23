module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 4'hF + 4'h1;
    assign o[i] = p;
  end
endmodule
