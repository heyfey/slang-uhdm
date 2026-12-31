module top;
  typedef logic [5:0] t6_t;
  parameter Z = 1;
  parameter W = 8;
  parameter X = W + 1;
  parameter Bu = Z ? X : 7;
  parameter [7:0] B8 = Z ? X : 7;
  parameter int Bi = Z ? X : 7;
  parameter integer Bg = Z ? X : 7;
  parameter logic [3:0] B4 = Z ? X : 7;
  parameter signed Bsu = Z ? X : 7;
  parameter t6_t Bt = Z ? X : 7;
  localparam Bl = Z ? X : 7;
  parameter signed Csu = X;
  parameter t6_t Ct = X;
  parameter integer Cg = X;
endmodule
