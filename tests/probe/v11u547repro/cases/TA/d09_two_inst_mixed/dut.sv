// typeParamArrLeafIsVar547: v11u547 attack TA/d09_two_inst_mixed
package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module mid #(parameter type T = logic [7:0]) (input logic [7:0] d, output logic [7:0] o);
  T arb [1:0];
  assign arb[0] = d;
  assign arb[1] = ~d;
  assign o = arb[0] ^ arb[1];
endmodule
module dut(input logic [7:0] d, output logic [7:0] o0, output logic [7:0] o1);
  mid #(.T(pk::s_t)) u0 (.d(d), .o(o0));
  mid u1 (.d(d), .o(o1));
endmodule
