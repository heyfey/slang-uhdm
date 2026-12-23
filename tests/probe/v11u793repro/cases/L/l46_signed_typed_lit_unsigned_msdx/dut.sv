module top(output [7:0] o);
  parameter logic signed [3:0] P = 4'bx10x;
  assign o = P;
endmodule
