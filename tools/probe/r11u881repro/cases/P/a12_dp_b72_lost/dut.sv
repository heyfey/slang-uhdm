module top;
  defparam u.P = 72'b100000000000000000000000000000000000000000000000000000000000000000000001;
  sub u();
endmodule

module sub;
  parameter [71:0] P = 72'h0;
endmodule
