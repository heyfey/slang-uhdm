module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    logic [3:0] v = p;
    assign o[i] = v;
  end
endmodule
