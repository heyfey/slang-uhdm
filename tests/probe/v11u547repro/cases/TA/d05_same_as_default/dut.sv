// typeParamArrLeafIsVar547: v11u547 attack TA/d05_same_as_default
module mid #(parameter type T = logic [7:0]) (input logic [7:0] d, output logic [7:0] o);
  T arb [1:0];
  assign arb[0] = d;
  assign arb[1] = ~d;
  assign o = arb[0] ^ arb[1];
endmodule
module dut(input logic [7:0] d, output logic [7:0] o);
  mid #(.T(logic [7:0])) u (.d(d), .o(o));
endmodule
