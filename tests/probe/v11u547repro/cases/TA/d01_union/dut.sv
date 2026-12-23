// typeParamArrLeafIsVar547: v11u547 attack TA/d01_union
package pk;
  typedef union packed { logic [7:0] a; logic [7:0] b; } u_t;
endpackage
module mid #(parameter type T = logic) (input logic [7:0] d, output logic [7:0] o);
  T arb [1:0];
  assign arb[0] = T'(d);
  assign arb[1] = T'(~d);
  assign o = 8'(arb[0]) ^ 8'(arb[1]);
endmodule
module dut(input logic [7:0] d, output logic [7:0] o);
  mid #(.T(pk::u_t)) u (.d(d), .o(o));
endmodule
