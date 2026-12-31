module top(input [4:0] i, output o);
  parameter signed p = "abc";
  assign o = p[i];
endmodule
