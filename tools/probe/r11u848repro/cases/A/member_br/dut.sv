// task 848 grid A: kind member, escaped name \a[0]
module top(input logic i, output logic o);
  typedef struct packed { logic \a[0] ; logic b; } s_t;
  s_t v;
  assign v.\a[0] = i;
  assign v.b = i;
  assign o = v.\a[0] ;
endmodule
