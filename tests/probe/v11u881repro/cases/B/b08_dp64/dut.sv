module top;
  defparam u.P = 12345678901234567890;
  sub u();
endmodule

module sub;
  parameter [63:0] P = 64'h0;
endmodule
