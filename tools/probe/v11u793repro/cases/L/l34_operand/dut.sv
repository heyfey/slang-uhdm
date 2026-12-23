module top(output [7:0] o);
  parameter P = 4'b1x0x;
  assign o = P | 8'd0;
endmodule
