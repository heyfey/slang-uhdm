module top(input [3:0] a, input c, output [3:0] q);
  localparam P = 4;
  foo #(P) u1 (.din(a), .clk(c), .q(q));
endmodule
