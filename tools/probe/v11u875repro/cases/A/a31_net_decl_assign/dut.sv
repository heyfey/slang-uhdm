module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  wire [3:0] n = P;
  assign o = n;
endmodule
