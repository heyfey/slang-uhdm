module sub();
  parameter real P = 2.5;
  real r = P;
endmodule

module top();
  sub #(.P(3.75)) u1();
  sub u2();
endmodule
