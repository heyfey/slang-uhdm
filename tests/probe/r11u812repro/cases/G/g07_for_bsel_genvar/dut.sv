module top(output int o [3]);
  localparam bit [2:0] m = 3'b101;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[i] + m[0];
    assign o[i] = p;
  end
endmodule
