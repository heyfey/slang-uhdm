module top;
  defparam u.P = 9223372036854775808;
  sub u();
endmodule

module sub;
  parameter [63:0] P = 64'h0;
endmodule
