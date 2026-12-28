// v848 grid Q: a member \\x  of a struct reached through a member s
module top(input logic i, output logic o);
  typedef struct packed { logic \\x ; logic b; } s_t;
  typedef struct packed { s_t s; logic c; } t_t;
  t_t v;
  assign v.s.\\x = i;
  assign v.s.b = i;
  assign v.c = i;
  assign o = v.s.\\x ;
endmodule
