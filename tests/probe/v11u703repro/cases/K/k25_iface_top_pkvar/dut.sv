package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ci #(parameter type T = logic);
  T v;
endinterface
module dut (input logic i, output logic o);
  pk::s_t s;
  assign s = {i, i};
  ci #(.T(pk::s_t)) x ();
  assign x.v.a = i;
  assign o = x.v.a ^ s.b;
endmodule
