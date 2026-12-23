module top(output int o [3]);
  localparam bit [7:0] m = 8'b1010_0101;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[i] + m[2];
    assign o[i] = p;
  end
endmodule
