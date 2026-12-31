module top(input [4:0] i, output o);
  parameter p = "abc";
  assign o = p[i];
endmodule
