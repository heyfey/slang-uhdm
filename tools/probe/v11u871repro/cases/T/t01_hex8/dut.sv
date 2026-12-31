module top;
  typedef logic [5:0] t6_t;
  parameter Z = 1;
  parameter X = 8'hA7;
  parameter Bu = Z ? X : 7;
  parameter [7:0] B8 = Z ? X : 7;
  parameter int Bi = Z ? X : 7;
  parameter integer Bg = Z ? X : 7;
  parameter logic [3:0] B4 = Z ? X : 7;
  parameter logic signed [7:0] Bs = Z ? X : 7;
  parameter signed Bsu = Z ? X : 7;
  parameter t6_t Bt = Z ? X : 7;
  localparam Bl = Z ? X : 7;
  parameter [15:0] B16 = Z ? X : 7;
endmodule
