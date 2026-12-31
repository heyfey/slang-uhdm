module top(input [10:0] v, input w, output reg o);
  parameter [3:0] P = 8;
  always @(*) o = v[P];
endmodule
