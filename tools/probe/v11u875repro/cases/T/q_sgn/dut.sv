module top(input [10:0] v, input w, output [3:0] o);
  parameter signed [3:0] P = 5;
  buf g(o[0], P);
endmodule
