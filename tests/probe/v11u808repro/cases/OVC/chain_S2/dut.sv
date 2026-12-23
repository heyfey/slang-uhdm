module top(output int o);
  localparam a0 = 2'b11;
  localparam a = a0;
  localparam p = (a + 2'b01) === 3'b100;
  assign o = p;
endmodule
