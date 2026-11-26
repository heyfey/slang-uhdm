// typeParamArrLeafIsVar547: v11u547 attack TR/r7_explicit_vec_same_default
module leaf #(parameter type T = logic [7:0]) (input T i [1:0], output T o [1:0]);
  T m [1:0];
  assign m[0] = i[0];
  assign m[1] = i[1];
  assign o[0] = m[1];
  assign o[1] = m[0];
endmodule
module dut(input logic [7:0] i [1:0], output logic [7:0] o [1:0]);
  leaf #(.T(logic [7:0])) l (.i(i), .o(o));
endmodule
