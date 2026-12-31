module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  wire n = v[P];
  assign o = n;
endmodule
