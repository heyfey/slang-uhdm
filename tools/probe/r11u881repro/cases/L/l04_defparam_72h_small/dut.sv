module top;
  defparam u.L = 72'h5;
  sub u();
endmodule

module sub;
  parameter [71:0] L = 72'h0;
endmodule
