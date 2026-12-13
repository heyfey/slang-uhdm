package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ci #(parameter type T = logic, parameter int D = 2);
  T v;
  logic k;
  modport mp (input v, output k);
endinterface
module dut (input logic i, output logic o);
  ci #(.T(pk::s_t)) x ();
  ci #(.T(pk::s_t)) y ();
  assign x.v.a = i;
  assign y.v.b = i;
  assign o = x.v.a ^ y.v.b;
endmodule
