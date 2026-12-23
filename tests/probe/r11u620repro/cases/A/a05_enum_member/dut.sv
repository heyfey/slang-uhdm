package p; typedef enum logic [1:0] {A, B} e_t; typedef struct packed { e_t a; logic b; } s_t; endpackage
module sub #(parameter type T = logic) (output logic o);
  T r [1:0];
  assign r[0] = '0;
  assign r[1] = '1;
  assign o = ^r[0];
endmodule
module top (output logic o);
  sub #(.T(p::s_t)) u (.o(o));
endmodule
