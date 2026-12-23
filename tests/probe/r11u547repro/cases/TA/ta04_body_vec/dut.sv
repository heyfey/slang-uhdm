// control for § typeParamArrLeafIsVar547: a type parameter bound to a logic vector, body array
module mid #(parameter type T = logic) (input logic [7:0] d, output logic [7:0] o);
  T arb [1:0];
  assign arb[0] = d;
  assign arb[1] = ~d;
  assign o = arb[0] ^ arb[1];
endmodule
module dut(input logic [7:0] d, output logic [7:0] o);
  mid #(.T(logic [7:0])) u (.d(d), .o(o));
endmodule
