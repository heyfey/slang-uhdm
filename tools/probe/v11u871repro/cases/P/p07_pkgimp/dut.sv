package q;
  parameter W = 8;
  parameter X = 8'h17;
  parameter A = W + 1;
endpackage
module top;
  import q::*;
  parameter Z = 1;
  parameter F1 = Z ? W : 3;
  parameter F2 = Z ? X : 3;
  parameter F3 = Z ? A : 3;
  parameter E1 = W;
  parameter E2 = X;
  parameter E3 = A;
endmodule
