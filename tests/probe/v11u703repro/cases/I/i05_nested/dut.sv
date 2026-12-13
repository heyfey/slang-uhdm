package pk;
  typedef struct packed { logic a; logic b; } s_t;
  typedef struct packed { s_t in; logic c; } n_t;
endpackage
interface ci #(parameter type T = logic, parameter int D = 2);
  T v;
  logic k;
  modport mp (input v, output k);
endinterface
module dut (input logic i, output logic o);
  ci #(.T(pk::n_t)) x ();
  assign x.v.in.a = i;
  assign o = x.v.in.a;
endmodule
