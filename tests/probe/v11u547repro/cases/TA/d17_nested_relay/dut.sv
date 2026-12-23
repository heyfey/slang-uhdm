// typeParamArrLeafIsVar547: v11u547 attack TA/d17_nested_relay
package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module leaf #(parameter type T = logic) (input logic [7:0] d, output logic [7:0] o);
  T arb [1:0];
  assign arb[0] = d;
  assign arb[1] = ~d;
  assign o = arb[0] ^ arb[1];
endmodule
module mid #(parameter type U = logic) (input logic [7:0] d, output logic [7:0] o);
  leaf #(.T(U)) l (.d(d), .o(o));
endmodule
module dut(input logic [7:0] d, output logic [7:0] o);
  mid #(.U(pk::s_t)) u (.d(d), .o(o));
endmodule
