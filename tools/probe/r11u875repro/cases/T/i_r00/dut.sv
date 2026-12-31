module top(input [10:0] v, input w, output o);
  parameter [0:0] P = 1;
  assign o = v[P];
endmodule
