module top;
  parameter Z = 1;
  parameter X = 8'hA7;
  parameter [3:0] V = 4'b1010;
  parameter integer N = -5;
  parameter [15:0] B1 = Z ? X : 7;
  parameter [7:0] B2 = Z ? X : 7;
  parameter [7:0] C1 = Z ? V : 2;
  parameter [3:0] C2 = Z ? V : 2;
  parameter [7:0] D1 = Z ? N : 7;
  parameter int D2 = Z ? N : 7;
endmodule
