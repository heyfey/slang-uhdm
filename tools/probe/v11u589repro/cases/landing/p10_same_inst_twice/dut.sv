program p (input logic [3:0] a);
endprogram
module top;
  logic [3:0] a;
  p u1 (a);
  p u2 (a);
endmodule
