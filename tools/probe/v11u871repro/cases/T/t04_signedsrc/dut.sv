module top;
  parameter Z = 1;
  parameter logic signed [7:0] X = -8'sd3;
  parameter logic [7:0] Y = 8'd200;
  parameter Bu = Z ? X : 7;
  parameter [7:0] B8 = Z ? X : 7;
  parameter int Bi = Z ? X : 7;
  parameter Cu = Z ? Y : 7;
  parameter logic signed [7:0] Cs = Z ? Y : 7;
  parameter Du = X;
  parameter Eu = Y;
endmodule
