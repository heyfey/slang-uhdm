package p;
  typedef struct packed { logic [3:0] op; logic [7:0] a; } d_t;
endpackage
module c #(parameter type T = logic) (output logic [7:0] o);
  T [3:0] x;
  assign x = '0;
  assign o = x[0].a;
endmodule
module top (output logic [7:0] o);
  c #(.T(p::d_t)) u (.o(o));
endmodule
