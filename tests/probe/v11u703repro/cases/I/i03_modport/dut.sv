package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ci #(parameter type T = logic, parameter int D = 2);
  T v;
  logic k;
  modport mp (input v, output k);
endinterface
module use_mp (ci.mp c, output logic o);
  assign o = c.v.a;
endmodule
module dut (input logic i, output logic o);
  ci #(.T(pk::s_t)) x ();
  assign x.v.a = i;
  use_mp um (.c(x.mp), .o);
endmodule
