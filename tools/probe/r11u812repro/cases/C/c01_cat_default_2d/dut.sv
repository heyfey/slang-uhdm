module top(output int o [3]);
  localparam bit [1:0][2:0] m = {3'b111, 3'b111};
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[1][i] + m[0][i];
    assign o[i] = p;
  end
endmodule
