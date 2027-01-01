module top;
  defparam u.P = 1234567890123456789;
  sub u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
