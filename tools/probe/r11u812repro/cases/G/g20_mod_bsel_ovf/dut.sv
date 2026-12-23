module top(output int o [3]);
  localparam bit [2:0] m = 3'b111;
  localparam p = m[0] + m[1];
  assign o[0] = p;
endmodule
