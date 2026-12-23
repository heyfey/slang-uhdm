module top(output int o);
  localparam bit [2:0] m = 3'b100;
  localparam p = m[2] + m[2];
  assign o = p;
endmodule
