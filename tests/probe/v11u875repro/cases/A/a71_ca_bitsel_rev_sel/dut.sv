module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  wire [0:10] r = v;
  assign o = r[P];
endmodule
