program p (output logic [3:0] o, output int k);
endprogram
module top;
  logic [3:0] o;
  int k;
  p u (o, k);
endmodule
