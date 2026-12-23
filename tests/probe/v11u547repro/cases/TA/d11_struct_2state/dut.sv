// typeParamArrLeafIsVar547: v11u547 attack TA/d11_struct_2state
package pk;
  typedef struct packed { bit [3:0] a; bit [3:0] b; } s_t;
endpackage
module mid #(parameter type T = logic) (input logic [7:0] d, output logic [7:0] o);
  T arb [1:0];
  assign arb[0] = d;
  assign arb[1] = ~d;
  assign o = arb[0] ^ arb[1];
endmodule
module dut(input logic [7:0] d, output logic [7:0] o);
  mid #(.T(pk::s_t)) u (.d(d), .o(o));
endmodule
