package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ifc #(parameter type T = logic);
  T v;
endinterface
module dut (output logic [2:0] o);
  for (genvar g = 0; g < 3; g++) begin : gb
    ifc #(.T(pk::s_t)) i ();
    assign o[g] = i.v.a;
  end
endmodule
