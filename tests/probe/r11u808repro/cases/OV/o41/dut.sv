module top(output int o);
  localparam bit [2:0] a = 3'b011;
  localparam p = a + 2'b01;
  assign o = p;
endmodule
