module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 8'b1111_0000 + 8'b0001_0000;
    assign o[i] = p;
  end
endmodule
