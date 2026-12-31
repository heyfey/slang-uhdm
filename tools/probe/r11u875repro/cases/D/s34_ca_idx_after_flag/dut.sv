module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  assign o = ((w & w) & 1'b0) & v[P];
endmodule
