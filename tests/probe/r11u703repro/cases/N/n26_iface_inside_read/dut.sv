package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ifc #(parameter type T = logic);
  T v;
  logic r;
  always_comb v.a = 1'b0;
  assign r = v.b;
endinterface
module dut (output logic o);
  ifc #(.T(pk::s_t)) i ();
  assign o = i.r;
endmodule
