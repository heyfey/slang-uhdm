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
  assign x.v = '0;
  assign o = x.v.a ^ i;
endmodule
