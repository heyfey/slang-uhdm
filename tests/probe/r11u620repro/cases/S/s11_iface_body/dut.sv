package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
interface ifc #(parameter type T = logic);
  T r;
endinterface
module top (output logic o);
  ifc #(.T(p::s_t)) u ();
  assign u.r = '0;
  assign o = u.r.b;
endmodule
