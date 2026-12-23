package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ci #(parameter type T = logic, parameter int D = 2);
  T arr [D];
  logic k;
endinterface
module dut (input logic i, output logic o);
  ci #(.T(pk::s_t)) x ();
  assign x.arr[0].a = i;
  assign o = x.arr[0].a;
endmodule
