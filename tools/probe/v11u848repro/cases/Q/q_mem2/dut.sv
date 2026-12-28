// v848 grid Q: control of q_mem, the member named \x  (no backslash in its text)
module top(input logic i, output logic o);
  typedef struct packed { logic \x ; logic b; } s_t;
  s_t v;
  assign v.\x = i;
  assign v.b = i;
  assign o = v.\x ;
endmodule
