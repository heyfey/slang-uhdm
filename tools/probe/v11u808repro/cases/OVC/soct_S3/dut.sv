module top(output int o);
  localparam a = 3'so7;
  localparam p = (a + 3'o1) | 1'b0;
  assign o = p;
endmodule
