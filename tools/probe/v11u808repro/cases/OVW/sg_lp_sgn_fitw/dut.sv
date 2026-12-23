module top(output int o);
  localparam a = 2'sb11;
  localparam p = a + 3'b001;
  assign o = p;
endmodule
