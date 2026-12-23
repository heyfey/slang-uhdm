package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ci #(parameter type T = logic, parameter int D = 2);
  T v;
  logic k;
  assign k = v.a;
endinterface
module dut (input logic i, output logic o);
  ci #(.T(pk::s_t)) x ();
  assign x.v.a = i;
  assign o = x.k;
endmodule
