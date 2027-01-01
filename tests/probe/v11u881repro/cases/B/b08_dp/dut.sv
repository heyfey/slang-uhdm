module top;
  defparam u.P = 12345678901234567890;
  sub u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
