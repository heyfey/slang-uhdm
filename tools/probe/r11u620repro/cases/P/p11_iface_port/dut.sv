package pk; typedef logic [2:0] w_t; endpackage
interface ifc #(parameter type T = logic) (input T a);
  logic o;
endinterface
module dut (input logic [2:0] a, output logic o);
  ifc #(.T(pk::w_t)) u (.a(a));
  assign o = u.o;
endmodule
