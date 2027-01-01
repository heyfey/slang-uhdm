module top;
  defparam u.P = '0;
  sub u();
endmodule

module sub;
  parameter [71:0] P = 72'h1;
endmodule
