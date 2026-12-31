module top(input [10:0] v, output o);
  parameter [3:0] P = 8;
  parameter [3:0] Q = 9;
  assign o = v[P];
endmodule
