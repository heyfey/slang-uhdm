module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  parameter [10:0] Q = 11'h155;
  assign o = Q[P] & w;
endmodule
