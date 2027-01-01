module s (input wire [3:0] a [2], output [3:0] o);
  assign o = a[0];
endmodule
module m (input [3:0] x [2], output [3:0] o, output [3:0] q);
  s u1 (.a(x), .o(o));
  s u2 (.a(x), .o(q));
endmodule
