// typeParamArrLeafIsVar547: v11u547 attack TA/d03_enum_int
package pk;
  typedef enum int { A = 0, B = 1 } e_t;
endpackage
module mid #(parameter type T = logic) (input logic [7:0] d, output logic [7:0] o);
  T arb [1:0];
  assign arb[0] = T'(d);
  assign arb[1] = T'(~d);
  assign o = 8'(arb[0]) ^ 8'(arb[1]);
endmodule
module dut(input logic [7:0] d, output logic [7:0] o);
  mid #(.T(pk::e_t)) u (.d(d), .o(o));
endmodule
