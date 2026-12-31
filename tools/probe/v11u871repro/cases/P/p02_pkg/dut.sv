package p;
  parameter W = 8;
  parameter Z = 1;
  parameter A = W + 1;
  parameter B = A;
  parameter C = Z ? W : 3;
  parameter X = 8'h17;
  parameter D = Z ? X : 3;
  typedef logic [W + 'd2 : 0] t_t;
endpackage
module top;
  import p::*;
  parameter E = p::A;
  parameter F = Z ? p::W : 3;
  parameter G = Z ? p::X : 3;
  t_t v;
endmodule
