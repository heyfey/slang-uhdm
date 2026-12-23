package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ifc #(parameter type T = logic);
  T v;
endinterface
module dut (output logic o, output logic o2);
  ifc #(.T(pk::s_t)) i ();
  ifc #(.T(pk::s_t)) j ();
  assign o = i.v.a;
  assign o2 = j.v.b;
endmodule
