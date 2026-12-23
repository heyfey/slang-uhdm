package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
interface ifc #(parameter type T = logic) (input T a);
  T r;
  assign r = a;
endinterface
module top (input logic [2:0] a, output logic o);
  ifc #(.T(p::s_t)) u (.a(a));
  assign o = u.r.b;
endmodule
