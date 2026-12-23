package p;
  parameter int N = 2;
  typedef logic [1:0] t;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  typedef enum logic [1:0] {E0, E1} e_t;
  typedef logic signed [1:0] ts;
endpackage
module top #(parameter int M = 2) (output logic o);
  p::t [M-1:0][p::N-1:0] x;
  p::s_t [1:0][1:0] s;
  p::e_t [1:0][1:0] e;
  p::ts [1:0][1:0] g;
  assign x = '0;
  assign s = '0;
  assign e = '0;
  assign g = '0;
  assign o = ^x ^ ^s ^ ^e ^ ^g;
endmodule
