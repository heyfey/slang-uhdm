// task 848 grid A: kind member, escaped name \9num
module top(input logic i, output logic o);
  typedef struct packed { logic \9num ; logic b; } s_t;
  s_t v;
  assign v.\9num = i;
  assign v.b = i;
  assign o = v.\9num ;
endmodule
