// task 848 grid A: kind member, escaped name \-x
module top(input logic i, output logic o);
  typedef struct packed { logic \-x ; logic b; } s_t;
  s_t v;
  assign v.\-x = i;
  assign v.b = i;
  assign o = v.\-x ;
endmodule
