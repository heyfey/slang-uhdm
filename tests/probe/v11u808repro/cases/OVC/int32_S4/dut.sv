module top(output int o);
  localparam int a = 32'b11;
  localparam p = (a + 2'b01) + 2'b00;
  assign o = p;
endmodule
