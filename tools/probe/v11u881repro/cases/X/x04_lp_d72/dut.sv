module top;
  localparam [71:0] L = 72'd2361183241434822606849;
  sub #(.P(L)) u();
endmodule

module sub;
  parameter [71:0] P = 72'h0;
endmodule
