module top(output int o);
  localparam a = 3'so7;
  localparam p = 1'b1 ? (a + 3'o1) : 2'b00;
  assign o = p;
endmodule
