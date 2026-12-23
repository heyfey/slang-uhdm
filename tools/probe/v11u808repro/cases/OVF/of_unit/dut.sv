localparam a = 2'b11;
module top(output int o);
  localparam p = a + 2'b01;
  assign o = p;
endmodule
