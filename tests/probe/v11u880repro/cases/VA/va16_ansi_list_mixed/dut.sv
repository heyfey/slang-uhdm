module m (input wire [3:0] a [2], input [3:0] b [2], output [3:0] o);
  assign o = a[0] & b[0];
endmodule
