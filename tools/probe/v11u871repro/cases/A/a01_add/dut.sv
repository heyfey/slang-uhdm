module top;
  parameter W = 8;
  parameter Z = 1;
  parameter A = W + 1;
  function automatic int f(int x); return x; endfunction
  parameter B01 = A;
  parameter B02 = (A);
  localparam B03 = A;
  parameter B04 = A + 0;
  parameter B05 = A + 1;
  parameter B06 = {A};
  parameter B07 = int'(A);
  parameter B08 = A[3:0];
  parameter B09 = f(A);
  parameter B10 = B01;
  parameter B11 = Z ? A : 3;
  parameter B12 = Z ? 3 : A;
  parameter B13 = !Z ? 3 : A;
  parameter B14 = (Z ? A : 3);
  parameter B15 = Z ? (A) : 3;
endmodule
