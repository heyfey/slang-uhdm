package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ci #(parameter type T = logic);
  T v, w, x;
endinterface
module dut (input logic i, output logic o);
  ci #(.T(pk::s_t)) y ();
  assign y.v.a = i;
  assign y.x.b = i;
  assign o = y.v.a ^ y.x.b;
endmodule
