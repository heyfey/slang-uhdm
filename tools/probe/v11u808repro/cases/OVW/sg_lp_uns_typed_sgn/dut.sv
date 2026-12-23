module top(output int o);
  localparam logic [1:0] a = 2'sb11;
  localparam p = a + 2'b01;
  assign o = p;
endmodule
