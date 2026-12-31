module sub;
  parameter W = 5;
  parameter X = 8'h17;
  parameter Z = 1;
  parameter B = W;
  parameter C = Z ? W : 7;
  parameter D = X;
  parameter E = Z ? X : 7;
  logic [W + 'd2 : 0] s;
endmodule
module top;
  sub u();
  sub a();
  defparam a.W = 9;
  sub b();
  defparam b.W = 4'd9;
  sub c();
  defparam c.X = 6;
  sub d();
  defparam d.X = 6'h3;
endmodule
