package pk;
  typedef struct packed { logic a; logic b; } s_t;
  typedef s_t al_t;
endpackage
interface ci #(parameter type T = logic, parameter int D = 2);
  T v;
  logic k;
  modport mp (input v, output k);
endinterface
module dut (input logic i, output logic o);
  ci #(.T(pk::al_t)) x ();
  assign x.v.a = i;
  assign o = x.v.a;
endmodule
