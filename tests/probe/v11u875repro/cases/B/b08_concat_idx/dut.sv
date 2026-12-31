module top(input [10:0] v, input [3:0] w, output [3:0] o);
  parameter [3:0] P = 8;
  assign o = {w[0], v[P]};
endmodule
