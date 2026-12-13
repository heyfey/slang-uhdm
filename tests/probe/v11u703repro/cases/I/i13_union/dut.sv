package pk;
  typedef union packed { logic [1:0] w; logic [1:0] x; } s_t;
endpackage
interface ci #(parameter type T = logic, parameter int D = 2);
  T v;
  logic k;
  modport mp (input v, output k);
endinterface
module dut (input logic i, output logic o);
  ci #(.T(pk::s_t)) x ();
  assign x.v.w = {i, i};
  assign o = x.v.w[0];
endmodule
