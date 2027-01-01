module top;
  defparam u.P = 9_223_372_036_854_775_807;
  sub u();
endmodule

module sub;
  parameter [63:0] P = 64'h0;
endmodule
