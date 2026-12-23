module top(output int o);
  localparam bit [1:0] a = 2'b11;
  localparam p = (a + 2'b01) === 3'b100;
  assign o = p;
endmodule
