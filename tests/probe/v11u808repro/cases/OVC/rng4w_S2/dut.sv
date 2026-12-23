module top(output int o);
  localparam [3:0] a = 4'b0011;
  localparam p = (a + 2'b01) === 3'b100;
  assign o = p;
endmodule
