module top(input [3:0] a, input c, output [3:0] q, output [3:0] q2);
  foo #(4) u1 (.din(a), .clk(c), .q(q)),
           u2 (.din(a), .clk(c), .q(q2));
endmodule
