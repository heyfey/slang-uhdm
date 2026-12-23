module top(output int o);
  localparam logic signed [1:0] a = 2'b11;
  localparam p = 1'b1 ? (a + 2'b01) : 2'b00;
  assign o = p;
endmodule
