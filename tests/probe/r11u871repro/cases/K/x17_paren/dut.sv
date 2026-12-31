module top;
  parameter W = 8;
  parameter A = W + 1;
  parameter B1 = (A);
  localparam B2 = A;
  parameter signed B3 = A;
endmodule
