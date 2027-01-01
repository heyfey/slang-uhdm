module top #(parameter N = 1) (input [N-1:0] d, input c, output [N-1:0] q);
  foo u_lat [N-1:0] (.so(q), .ck(c), .sd(d));
endmodule
