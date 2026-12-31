module top(input [10:0] v, input [3:0] w, output [3:0] o);
  parameter [3:0] P = 8;
  assign o = 1'b1 ? v[P] : 1'b0;
endmodule
