package pk;
  typedef struct packed { logic [3:0] x; logic [2:0] y; } s_t;
endpackage
module sub #(parameter int W = 7) (input logic [W-1:0] s, output logic h);
  assign h = ^s;
endmodule
module top #(parameter bit P = 1'b1) (input logic [6:0] a, b, output logic h);
  sub u (.s(P ? a : b), .h(h));
endmodule
