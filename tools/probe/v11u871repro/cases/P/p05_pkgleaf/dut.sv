package q;
  parameter W = 8;
  parameter X = 8'h17;
  parameter A = W + 1;
endpackage
module top;
  parameter Z = 1;
  parameter F1 = Z ? q::W : 3;
  parameter F2 = Z ? q::X : 3;
  parameter F3 = Z ? q::A : 3;
  parameter E1 = q::W;
  parameter E2 = q::X;
  parameter E3 = q::A;
endmodule
