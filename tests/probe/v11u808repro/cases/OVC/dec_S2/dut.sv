module top(output int o);
  localparam a = 2'd3;
  localparam p = (a + 2'b01) === 3'b100;
  assign o = p;
endmodule
