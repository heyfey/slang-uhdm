// typeParamArrLeafIsVar547: v11u547 attack TR/r2_explicit_same_as_default
package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module leaf #(parameter type T = pk::s_t) (input T i [1:0], output T o [1:0]);
  T m [1:0];
  assign m[0] = i[0];
  assign m[1] = i[1];
  assign o[0] = m[1];
  assign o[1] = m[0];
endmodule
module dut(input pk::s_t i [1:0], output pk::s_t o [1:0]);
  leaf #(.T(pk::s_t)) l (.i(i), .o(o));
endmodule
