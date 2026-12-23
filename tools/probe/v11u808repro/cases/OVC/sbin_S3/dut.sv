module top(output int o);
  localparam a = 2'sb11;
  localparam p = (a + 2'b01) | 1'b0;
  assign o = p;
endmodule
