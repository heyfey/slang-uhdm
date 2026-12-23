module top(output int o);
  localparam a = 2'b11 + 2'b01;
  localparam p = 1'b1 ? a : 3'b000;
  assign o = p;
endmodule
