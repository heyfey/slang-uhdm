module top;
  parameter Z = 1;
  parameter A = 'h17;
  parameter B01 = A;
  parameter B02 = (A);
  localparam B03 = A;
  parameter B10 = B01;
  parameter B11 = Z ? A : 3;
  parameter B12 = Z ? 3 : A;
  parameter B13 = !Z ? 3 : A;
endmodule
