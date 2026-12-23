module top(output int o [3]);
  if (1) begin : g
    localparam p = 1'b1 + 1'b0;
    assign o[0] = p;
  end
endmodule
