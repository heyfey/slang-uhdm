module top(input [4:0] i, output o);
  parameter [7:0] p = "a";
  assign o = p[i];
endmodule
