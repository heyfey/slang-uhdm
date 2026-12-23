module top(output int o);
  localparam a = 2'b11;
  localparam b = 2'b01;
  localparam p = a + b;
  assign o = p;
endmodule
