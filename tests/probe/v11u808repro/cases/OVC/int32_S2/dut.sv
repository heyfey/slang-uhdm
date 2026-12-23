module top(output int o);
  localparam int a = 32'b11;
  localparam p = (a + 2'b01) === 3'b100;
  assign o = p;
endmodule
