module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  buf g[1:0] (o[1:0], P[1:0]);
endmodule
