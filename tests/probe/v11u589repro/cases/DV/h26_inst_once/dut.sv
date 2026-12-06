module m (input logic [1:0] a, int b);
endmodule
module top;
  logic [1:0] a; int b;
  m u (.a(a), .b(b));
endmodule
