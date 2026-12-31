module top(input [10:0] v, input w, output [3:0] o);
  parameter [0:0] P = 1;
  buf g(o[0], P);
endmodule
