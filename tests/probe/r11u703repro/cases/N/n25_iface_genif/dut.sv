package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ifc #(parameter type T = logic);
  T v;
endinterface
module dut #(parameter int P = 1) (output logic o);
  if (P == 1) begin : gi
    ifc #(.T(pk::s_t)) i ();
    assign o = i.v.a;
  end
endmodule
