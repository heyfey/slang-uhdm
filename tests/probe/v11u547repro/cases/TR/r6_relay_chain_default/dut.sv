// typeParamArrLeafIsVar547: v11u547 attack TR/r6_relay_chain_default
package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module leaf #(parameter type T = logic [7:0]) (input T i [1:0], output T o [1:0]);
  T m [1:0];
  assign m[0] = i[0];
  assign m[1] = i[1];
  assign o[0] = m[1];
  assign o[1] = m[0];
endmodule
module dut #(parameter type B = pk::s_t, parameter type U = B) (input U i [1:0], output U o [1:0]);
  leaf #(.T(U)) l (.i(i), .o(o));
endmodule
