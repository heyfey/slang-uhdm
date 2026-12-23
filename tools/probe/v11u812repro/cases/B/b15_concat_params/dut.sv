module top(output int o [3]);
  localparam bit a = 1'b1, b = 1'b0, c = 1'b0;
  localparam bit [2:0] m = {a, b, c};
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[i] + m[i];
    assign o[i] = p;
  end
endmodule
