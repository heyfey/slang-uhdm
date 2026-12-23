package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

interface ifc #(parameter type T = logic) (input T i);
  T r;
  assign r = i;
endinterface
module dut (input logic [3:0] i, output logic o);
  ifc #(.T(pk::s_t)) f (.i(i));
  assign o = ^f.r;
endmodule
