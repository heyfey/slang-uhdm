program p (input logic signed [3:0] a, input longint b, input time t);
endprogram
module top;
  logic signed [3:0] a;
  longint b;
  time t;
  p u (a, b, t);
endmodule
