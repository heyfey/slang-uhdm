module top;
  defparam u.P = 3 + 4;
  sub u();
endmodule

module sub;
  parameter [63:0] P = 64'h0;
endmodule
