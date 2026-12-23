package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ci #(parameter type T = logic, parameter int D = 2);
  T v;
  logic k;
  modport mp (input v, output k);
endinterface
module dut (input logic i, output logic o);
  for (genvar g = 0; g < 3; g++) begin : gf
    ci #(.T(pk::s_t)) x ();
    assign x.v.a = i;
  end
  assign o = gf[1].x.v.a;
endmodule
