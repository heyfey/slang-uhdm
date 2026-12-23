module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 2 'b 11 + 2'b01;
    assign o[i] = p;
  end
endmodule
