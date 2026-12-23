module top(output int o [3]);
  localparam bit [3:1] m = 3'b111;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[1] + m[2];
    assign o[i] = p;
  end
endmodule
