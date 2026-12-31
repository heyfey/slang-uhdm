module top;
  parameter W = 8;
  parameter Z = 0;
  parameter A = (!Z) ? 7 : W;
  parameter B1 = A;
  parameter int B2 = A;
  parameter [7:0] B3 = A;
  parameter logic [7:0] B4 = A;
endmodule
