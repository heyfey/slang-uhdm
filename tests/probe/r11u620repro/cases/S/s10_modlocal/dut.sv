module sub #(parameter type T = logic) (output logic o);
  T r;
  assign r = '0;
  assign o = ^r;
endmodule
module top (output logic o);
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  sub #(.T(s_t)) u (.o(o));
endmodule
