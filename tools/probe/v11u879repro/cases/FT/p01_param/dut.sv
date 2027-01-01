module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
  parameter X0 = 1 + 2;
  parameter X1 = A + 1;
  parameter X2 = A + B;
  parameter X3 = -A;
  parameter X4 = A > 1 ? 4 : 5;
  parameter X5 = {A[1:0], 2'b01};
  parameter X6 = {2{2'b10}};
  parameter X7 = A << 2;
  parameter X8 = A == 3;
  parameter X9 = $clog2(A);
  parameter X10 = $bits(A);
  parameter X11 = $signed(A);
  parameter X12 = $countones(A);
  parameter X13 = f(A);
  parameter X14 = A[1:0];
  parameter X15 = int'(A);
  parameter X16 = A;
endmodule
