module top(output int o);
  localparam a = 2'b10;
  localparam p = a + 2'b01;
  assign o = p;
endmodule
