// task 848 grid A: kind member, escaped name \$10
module top(input logic i, output logic o);
  typedef struct packed { logic \$10 ; logic b; } s_t;
  s_t v;
  assign v.\$10 = i;
  assign v.b = i;
  assign o = v.\$10 ;
endmodule
