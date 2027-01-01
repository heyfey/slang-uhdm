module top;
  defparam u.P = 'h7FFFFFFFFFFFFFFF;
  sub u();
endmodule

module sub;
  parameter [63:0] P = 0;
endmodule
