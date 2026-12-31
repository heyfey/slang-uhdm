module sub;
  parameter real P = 2.0;
  int r = P;
endmodule

module top();
  sub u1();
  defparam u1.P = 4.0;
endmodule
