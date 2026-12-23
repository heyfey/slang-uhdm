module top(output int o [3], output int q [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    localparam r = 2'b10 * 2'b11;
    assign o[i] = p;
    assign q[i] = r;
  end
endmodule
