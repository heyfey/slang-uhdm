module top;
  defparam u.P = 4294967297;
  sub u();
endmodule

module sub;
  parameter [31:0] P = 32'h0;
endmodule
