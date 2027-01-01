module top(output [63:0] o1, output [63:0] o2, output [63:0] o3, output [63:0] o4,
           output [63:0] o5, output [63:0] o6, output [63:0] o7, output [63:0] o8);
  parameter real P = 2.0;
  localparam real Q = P;
  parameter real P5 = 2.5;
  assign o1 = Q * 1000;
  assign o2 = P * 1000;
  assign o3 = P5 * 2;
  assign o4 = P5 * 1000;
  assign o5 = Q + 1;
  assign o6 = -P;
  assign o7 = P * 1.5;
  assign o8 = P - 5;
endmodule
