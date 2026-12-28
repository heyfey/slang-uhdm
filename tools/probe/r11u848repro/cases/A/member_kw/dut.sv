// task 848 grid A: kind member, escaped name \int
module top(input logic i, output logic o);
  typedef struct packed { logic \int ; logic b; } s_t;
  s_t v;
  assign v.\int = i;
  assign v.b = i;
  assign o = v.\int ;
endmodule
