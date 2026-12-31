module sub;
  parameter real P = 2.5;
  int r = P;
endmodule

module top();
  sub #(.P(4.0)) u1();
  sub u2();
endmodule
