module top;
  parameter Z = 1;
  parameter integer N = -5;
  parameter Bu = Z ? N : 7;
  parameter [7:0] B8 = Z ? N : 7;
  parameter int Bi = Z ? N : 7;
  parameter logic [3:0] B4 = Z ? N : 7;
  parameter Cu = N;
  parameter [7:0] C8 = N;
endmodule
