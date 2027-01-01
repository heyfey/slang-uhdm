module top(input [3:0] a, input c, output [3:0] q);
  foo #(1.5) u1 (.din(a), .clk(c), .q(q));
endmodule
