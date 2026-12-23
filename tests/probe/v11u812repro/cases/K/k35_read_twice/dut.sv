module top(output int o [3], output int q [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    assign o[i] = p;
    assign q[i] = p;
  end
endmodule
