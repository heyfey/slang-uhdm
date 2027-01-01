module top;
  defparam u.P = 9223372036854775807;
  sub u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
