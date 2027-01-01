module top;
  defparam u.L = 64'h000012300000cdef;
  sub u();
endmodule

module sub;
  parameter [63:0] L = 64'h0;
endmodule
