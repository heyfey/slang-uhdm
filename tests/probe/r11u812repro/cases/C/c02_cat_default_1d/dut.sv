module top(output int o [3]);
  localparam bit [2:0] m = {1'b1, 1'b1, 1'b1};
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[0] + m[1];
    assign o[i] = p;
  end
endmodule
