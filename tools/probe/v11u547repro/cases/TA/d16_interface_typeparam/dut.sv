// typeParamArrLeafIsVar547: v11u547 attack TA/d16_interface_typeparam
package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
interface ifc #(parameter type T = logic);
  T m [1:0];
endinterface
module dut(input logic [7:0] d, output logic [7:0] o);
  ifc #(.T(pk::s_t)) i0 ();
  assign i0.m[0] = d;
  assign i0.m[1] = ~d;
  assign o = i0.m[0] ^ i0.m[1];
endmodule
