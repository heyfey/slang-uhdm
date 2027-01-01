module top;
  defparam u.P = 1234567890123456789;
  sub u();
endmodule

module sub;
  parameter [63:0] P = 64'h0;
endmodule
