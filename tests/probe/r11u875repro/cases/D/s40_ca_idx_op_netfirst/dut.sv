module top(input [10:0] v, input [3:0] w, output o);
  parameter [3:0] P = 8;
  assign o = v[w + P];
endmodule
