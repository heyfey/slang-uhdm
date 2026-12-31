module sub;
  parameter real P = 2.5;
  real r = P;
endmodule

module top();
  sub u1();
  sub u2();
  defparam u1.P = 4.5;
endmodule
