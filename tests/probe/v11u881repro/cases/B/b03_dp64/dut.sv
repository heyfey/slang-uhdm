module top;
  defparam u.P = 18446744073709551615;
  sub u();
endmodule

module sub;
  parameter [63:0] P = 64'h0;
endmodule
