// task 848 grid A: kind member, escaped name \a::b
module top(input logic i, output logic o);
  typedef struct packed { logic \a::b ; logic b; } s_t;
  s_t v;
  assign v.\a::b = i;
  assign v.b = i;
  assign o = v.\a::b ;
endmodule
