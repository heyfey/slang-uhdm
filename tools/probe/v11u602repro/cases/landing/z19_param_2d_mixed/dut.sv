module top(input logic [7:0] a, output logic [7:0] y);
  parameter N = 2;
  localparam bit signed [-1:1][N-1:-1] P = '0;
  localparam bit [0:3][-N:0] Q = '1;
  assign y = a + P[0] + Q[1];
endmodule
