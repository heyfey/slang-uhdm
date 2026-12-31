module top;
  parameter W = 5;
  parameter Z = 1;
  parameter A = Z ? W : 7;
  parameter B = A;
endmodule
