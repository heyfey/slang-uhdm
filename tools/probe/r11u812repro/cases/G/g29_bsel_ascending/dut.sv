module top(output int o [3]);
  localparam bit [0:2] m = 3'b111;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[0] + m[1];
    assign o[i] = p;
  end
endmodule
