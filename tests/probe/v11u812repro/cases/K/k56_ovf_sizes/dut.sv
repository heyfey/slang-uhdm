module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 2'b10 + 3'b111;
    assign o[i] = p;
  end
endmodule
