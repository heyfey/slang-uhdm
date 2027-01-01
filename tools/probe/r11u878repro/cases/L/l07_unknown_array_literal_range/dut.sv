module top(input [0:0] d, input c, output [0:0] q);
  foo u_lat [0:0] (.so(q), .ck(c), .sd(d));
endmodule
