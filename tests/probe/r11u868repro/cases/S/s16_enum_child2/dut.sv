// § enumMemberSelFold868
module c(output o);
  enum logic [6:0] { E = 7'h33 } v;
  assign o = E[0];
endmodule
module top(output o1, o2);
  c u1(o1);
  c u2(o2);
endmodule
