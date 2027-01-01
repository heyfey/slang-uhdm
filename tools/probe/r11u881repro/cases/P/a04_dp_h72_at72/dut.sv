module top;
  defparam u.P = 72'h5;
  sub u();
endmodule

module sub;
  parameter [71:0] P = 72'h0;
endmodule
