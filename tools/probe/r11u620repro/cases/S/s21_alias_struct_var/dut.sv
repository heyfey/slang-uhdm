package p; typedef enum logic [1:0] {A, B} e_t; typedef struct packed { e_t a; logic b; } b_t; typedef b_t a_t; endpackage
module sub #(parameter type T = logic) (output logic o);
  T r;
  assign r = '0;
  assign o = ^r;
endmodule
module top (output logic o);
  sub #(.T(p::a_t)) u (.o(o));
endmodule
