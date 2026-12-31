module top(input [4:0] i, output o);
  parameter [3*8-1:0] p = 24'h616263;
  assign o = p[i];
endmodule
