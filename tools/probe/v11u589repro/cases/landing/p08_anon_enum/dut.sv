program p (input enum logic [1:0] {A, B} e);
endprogram
module top;
  logic [1:0] e;
  p u (e);
endmodule
