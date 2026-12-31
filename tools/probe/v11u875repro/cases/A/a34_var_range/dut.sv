module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  logic [P:0] r;
  assign o = r[3:0];
endmodule
