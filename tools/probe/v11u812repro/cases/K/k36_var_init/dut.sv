module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    wire [3:0] w = p;
    assign o[i] = w;
  end
endmodule
