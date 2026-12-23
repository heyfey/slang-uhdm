module top(output int o);
  localparam a0 = 2'b11;
  localparam a = a0;
  localparam p = (a + 2'b01) | 1'b0;
  assign o = p;
endmodule
