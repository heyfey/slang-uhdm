package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

interface ifc #(parameter type T = logic);
  T r;
endinterface
module dut (input logic [3:0] i, output logic o);
  ifc #(.T(pk::d_t)) f ();
  assign f.r = i;
  assign o = ^f.r;
endmodule
