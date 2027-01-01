module top;
  defparam u.L = 256'h000012300000000000000000000000000000000000000000000000000000cdef;
  sub u();
endmodule

module sub;
  parameter [255:0] L = 256'h0;
endmodule
