// typeParamArrLeafIsVar547: v11u547 attack TA/d08_scalar_logic
module mid #(parameter type T = bit) (input logic d, output logic o);
  T arb [1:0];
  assign arb[0] = d;
  assign arb[1] = ~d;
  assign o = arb[0] ^ arb[1];
endmodule
module dut(input logic d, output logic o);
  mid #(.T(logic)) u (.d(d), .o(o));
endmodule
