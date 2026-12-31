module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  logic [3:0] m [0:9];
  assign o = m[P];
endmodule
