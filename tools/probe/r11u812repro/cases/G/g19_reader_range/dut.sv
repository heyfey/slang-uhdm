module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    logic [p:0] w;
    assign w = '1;
    assign o[i] = w;
  end
endmodule
