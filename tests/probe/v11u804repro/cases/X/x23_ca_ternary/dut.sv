module top(input c, output [15:0] o);
  assign o = c ? 1'b1 << 8 : 1'b0;
endmodule
