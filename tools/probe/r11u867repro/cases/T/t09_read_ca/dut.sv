module top(input [10:0] v, output o);
  parameter [3:0] P = 8;
  assign o = v[0] == P;
endmodule
