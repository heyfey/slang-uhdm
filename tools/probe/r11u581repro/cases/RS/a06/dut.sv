package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
typedef struct packed { logic [p::W-1:0] x; logic y; } s_t;
module top(input s_t a, output s_t b);
  assign b = a;
endmodule
