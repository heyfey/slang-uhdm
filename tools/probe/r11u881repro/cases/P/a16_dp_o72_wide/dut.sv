module top;
  defparam u.P = 72'o4000000000000000000001;
  sub u();
endmodule

module sub;
  parameter [71:0] P = 72'h0;
endmodule
