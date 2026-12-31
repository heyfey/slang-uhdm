module sub;
  parameter real P = 2.5;
  real r = P;
endmodule

module top();
  sub #(.P(4)) u1();
endmodule
