module sub;
  parameter W = 5;
  parameter X = 8'h17;
  parameter Z = 1;
  parameter B = W;
  parameter C = Z ? W : 7;
  parameter D = X;
  parameter E = Z ? X : 7;
  parameter F = Z ? (W + 1) : 7;
endmodule
module top;
  sub u();
  sub #(.W(9)) a();
  sub #(.W(4'd9)) b();
  sub #(.X(6)) c();
  sub #(.X(6'h3)) d();
  sub #(.W('h3)) e();
endmodule
