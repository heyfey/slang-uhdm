module e #(parameter W = 1) (input [3:0] i, output [3:0] o);
  assign o = i + W;
endmodule
module top(input [3:0] a, output [3:0] q);
  e #(4) u1 (.i(a), .o(q));
endmodule
