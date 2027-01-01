module top;
  defparam u.P = 72'h1FF;
  sub u();
endmodule

module sub;
  parameter [7:0] P = 8'h0;
endmodule
