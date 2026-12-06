program p1 (input logic [3:0] a);
endprogram
program p2 (input logic [7:0] b);
endprogram
module top;
  logic [3:0] a;
  p1 u (.a(a));
endmodule
