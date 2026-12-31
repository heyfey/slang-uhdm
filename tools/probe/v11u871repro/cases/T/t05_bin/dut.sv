module top;
  parameter Z = 1;
  parameter [3:0] V = 4'b1010;
  parameter U = 'b11;
  parameter Bu = Z ? V : 2;
  parameter [7:0] B8 = Z ? V : 2;
  parameter int Bi = Z ? V : 2;
  parameter logic [1:0] B2 = Z ? V : 2;
  parameter Cu = Z ? U : 2;
  parameter [7:0] C8 = Z ? U : 2;
  parameter int Ci = Z ? U : 2;
endmodule
