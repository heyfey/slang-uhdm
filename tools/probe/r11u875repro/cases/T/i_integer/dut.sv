module top(input [10:0] v, input w, output o);
  parameter integer P = 8;
  assign o = v[P];
endmodule
