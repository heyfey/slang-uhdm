module top(input [4:0] i, output o);
  parameter [3*8-1:0] p = "abc";
  assign o = p[i];
endmodule
