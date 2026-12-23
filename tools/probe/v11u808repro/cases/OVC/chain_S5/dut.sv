module top(output int o);
  localparam a0 = 2'b11;
  localparam a = a0;
  localparam p = 1'b1 ? (a + 2'b01) : 2'b00;
  assign o = p;
endmodule
