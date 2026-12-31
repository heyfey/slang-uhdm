module sub;
  parameter W = 5;
  parameter A = W + 1;
  parameter B = A;
  parameter Z = 1;
  parameter C = Z ? A : 7;
endmodule
module top;
  sub u();
  sub #(.W(9)) a();
  sub #(.W(4'd9)) b();
endmodule
