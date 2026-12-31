package pk;
  parameter [23:0] P = "abc";
endpackage

module top(input [4:0] i, output o);
  assign o = pk::P[i];
endmodule
