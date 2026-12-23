module m #(parameter P = 1) (input logic [P:0] a, int b);
endmodule
module top;
  logic [1:0] a1; logic [3:0] a2; int b1, b2;
  m #(1) u1 (.a(a1), .b(b1));
  m #(3) u2 (.a(a2), .b(b2));
endmodule
