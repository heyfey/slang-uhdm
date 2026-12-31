module top(input [10:0] v, input w, output o);
  typedef logic [3:0] t4;
  parameter t4 P = 8;
  assign o = v[P];
endmodule
