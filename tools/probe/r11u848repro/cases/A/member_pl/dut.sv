// task 848 grid A: kind member, escaped name \abc
module top(input logic i, output logic o);
  typedef struct packed { logic \abc ; logic b; } s_t;
  s_t v;
  assign v.\abc = i;
  assign v.b = i;
  assign o = v.\abc ;
endmodule
