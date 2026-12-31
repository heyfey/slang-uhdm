module top;
  parameter Z = 1;
  parameter A = 5;
  parameter N = -3;
  parameter S = 4'sd5;
  parameter B01 = A;
  parameter B10 = B01;
  parameter B11 = Z ? A : 3;
  parameter B13 = !Z ? 3 : A;
  parameter C01 = N;
  parameter C11 = Z ? N : 3;
  parameter D01 = S;
  parameter D11 = Z ? S : 3;
endmodule
