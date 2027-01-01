module top;
  defparam u.P = "HELLO";
  sub u();
endmodule

module sub;
  parameter [71:0] P = 72'h0;
endmodule
