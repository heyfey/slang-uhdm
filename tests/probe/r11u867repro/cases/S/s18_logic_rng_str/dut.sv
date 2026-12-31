module top(input [4:0] i, output o);
  parameter logic [23:0] p = "abc";
  assign o = p[i];
endmodule
