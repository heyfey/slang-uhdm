module top(input [10:0] v, input w, output o);
  parameter logic [3:0] P = 8;
  assign o = v[P[2:0]];
endmodule
