module top(output int o);
  localparam a = 2'sb11;
  localparam p = (a + 2'b01) + 2'b00;
  assign o = p;
endmodule
