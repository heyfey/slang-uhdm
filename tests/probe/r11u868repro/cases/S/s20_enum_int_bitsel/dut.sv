// § enumMemberSelFold868
module top(output o);
  enum { A, B, C = 5 } v;
  assign o = C[2];
endmodule
