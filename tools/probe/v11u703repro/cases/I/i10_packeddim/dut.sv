package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ci #(parameter type T = logic, parameter int D = 2);
  T [1:0] pv;
endinterface
module dut (input logic i, output logic o);
  ci #(.T(pk::s_t)) x ();
  assign x.pv[0].a = i;
  assign o = x.pv[0].a;
endmodule
