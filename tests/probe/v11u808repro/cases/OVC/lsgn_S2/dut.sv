module top(output int o);
  localparam logic signed [1:0] a = 2'b11;
  localparam p = (a + 2'b01) === 3'b100;
  assign o = p;
endmodule
