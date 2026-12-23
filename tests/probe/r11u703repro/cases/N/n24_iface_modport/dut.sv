package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ifc #(parameter type T = logic);
  T v;
endinterface
module c (ifc x, output logic o);
  assign o = x.v.a;
endmodule
module dut (output logic o);
  ifc #(.T(pk::s_t)) i ();
  c uc (.x(i), .o);
endmodule
