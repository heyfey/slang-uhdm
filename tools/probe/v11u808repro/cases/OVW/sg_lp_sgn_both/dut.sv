module top(output int o);
  localparam a = 2'sb11;
  localparam b = 2'sb01;
  localparam p = a + b;
  assign o = p;
endmodule
