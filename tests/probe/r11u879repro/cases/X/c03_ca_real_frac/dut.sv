module top(output [63:0] o1, output [63:0] o2);
  parameter real P = 2.0;
  parameter real P5 = 2.5;
  assign o1 = P5 * 2;
  assign o2 = P * 1.5;
endmodule
