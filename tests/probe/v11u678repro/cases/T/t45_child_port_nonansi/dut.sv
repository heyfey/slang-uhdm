module ch(p, q);
  typedef struct packed { logic a; logic [2:0] b; } s_t;
  typedef s_t a_t;
  input a_t p;
  output logic [3:0] q;
  assign q = p;
endmodule
module top(input logic [3:0] i, output logic [3:0] o);
  ch c0(.p(i), .q(o));
endmodule
