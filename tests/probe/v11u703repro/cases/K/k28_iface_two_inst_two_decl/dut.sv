package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ci #(parameter type T = logic);
  T v, w;
endinterface
module dut (input logic i, output logic o);
  ci #(.T(pk::s_t)) x ();
  ci #(.T(pk::s_t)) y ();
  assign x.v.a = i;
  assign y.w.b = i;
  assign o = x.v.a ^ y.w.b;
endmodule
