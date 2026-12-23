program p (input logic [1:0] a, int b);
endprogram
module top;
  logic [1:0] a;
  int b;
  p u (a, b);
endmodule
