module top(output int o);
  localparam int a = 32'b11;
  localparam p = (a + 2'b01) | 1'b0;
  assign o = p;
endmodule
