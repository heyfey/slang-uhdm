package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ifc #(parameter type T = logic);
  T v;
  assign v = '0;
endinterface
module dut (output logic o);
  ifc #(.T(pk::s_t)) i ();
  assign o = i.v.a;
endmodule
