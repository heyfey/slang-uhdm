program p (input logic [3:0] a, b, c);
endprogram
module top;
  logic [3:0] a, b, c;
  p u (a, b, c);
endmodule
