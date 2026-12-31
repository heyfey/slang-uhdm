module sub(input [4:0] i, output o);
  parameter [23:0] p = "abc";
  assign o = p[i];
endmodule

module top(input [4:0] i, output o);
  sub u(i, o);
  defparam u.p = "xyz";
endmodule
