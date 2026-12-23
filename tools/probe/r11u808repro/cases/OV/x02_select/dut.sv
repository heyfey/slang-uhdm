module top(output int o);
  localparam bit [2:0] m = 3'b111;
  localparam p = m[0] + m[1];
  assign o = p;
endmodule
