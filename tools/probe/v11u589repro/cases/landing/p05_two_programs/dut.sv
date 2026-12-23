program p1 (input logic [3:0] a);
endprogram
program p2 (input logic [3:0] a);
endprogram
module top;
  logic [3:0] a;
  p1 u1 (a);
  p2 u2 (a);
endmodule
