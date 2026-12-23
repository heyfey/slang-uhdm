module top(output int o);
  localparam [3:0] a = 4'b0011;
  localparam p = 1'b1 ? (a + 2'b01) : 2'b00;
  assign o = p;
endmodule
