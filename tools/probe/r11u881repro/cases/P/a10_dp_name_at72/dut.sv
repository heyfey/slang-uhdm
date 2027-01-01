module top;
  localparam Q = 72'h5;
  defparam u.P = Q;
  sub u();
endmodule

module sub;
  parameter [71:0] P = 72'h0;
endmodule
